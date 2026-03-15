import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/content_model.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  factory FirebaseService() {
    return _instance;
  }

  FirebaseService._internal();

  // Daily Inspiration Methods
  Future<DailyInspiration?> getTodayInspiration() async {
    try {
      final today = DateTime.now();
      final dateStr =
          '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

      final snapshot = await _firestore
          .collection('daily_inspirations')
          .where('date', isEqualTo: dateStr)
          .limit(1)
          .get();

      if (snapshot.docs.isNotEmpty) {
        debugPrint('✅ Daily inspiration loaded for $dateStr');
        return DailyInspiration.fromMap(
          snapshot.docs.first.data(),
          snapshot.docs.first.id,
        );
      }
      debugPrint('⚠️ No daily inspiration found for $dateStr');
      return null;
    } catch (e) {
      debugPrint('❌ Error fetching daily inspiration: $e');
      return null;
    }
  }

  // Books Management
  Future<List<Book>> getBooks(String category) async {
    try {
      final snapshot = await _firestore
          .collection('books')
          .where('category', isEqualTo: category)
          .get();

      debugPrint(
          '✅ ${snapshot.docs.length} books fetched for category: $category');
      return snapshot.docs
          .map((doc) => Book.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      debugPrint('❌ Error fetching books: $e');
      return [];
    }
  }

  Future<Book?> getBook(String bookId) async {
    try {
      final snapshot = await _firestore.collection('books').doc(bookId).get();

      if (snapshot.exists) {
        debugPrint('✅ Book loaded: $bookId');
        return Book.fromMap(snapshot.data() as Map<String, dynamic>, bookId);
      }
      debugPrint('⚠️ Book not found: $bookId');
      return null;
    } catch (e) {
      debugPrint('❌ Error fetching book: $e');
      return null;
    }
  }

  // Reading Progress
  Future<void> saveReadingProgress(
    String userId,
    String bookId,
    int currentChapter,
    double progress,
  ) async {
    try {
      await _firestore
          .collection('reading_progress')
          .doc('${userId}_$bookId')
          .set({
        'userId': userId,
        'bookId': bookId,
        'currentChapter': currentChapter,
        'progress': progress,
        'lastUpdated': DateTime.now().toIso8601String(),
      }, SetOptions(merge: true));
      debugPrint(
          '✅ Reading progress saved: $bookId (${(progress * 100).toStringAsFixed(1)}%)');
    } catch (e) {
      debugPrint('❌ Error saving reading progress: $e');
    }
  }

  Future<Map<String, dynamic>?> getReadingProgress(
    String userId,
    String bookId,
  ) async {
    try {
      final snapshot = await _firestore
          .collection('reading_progress')
          .doc('${userId}_$bookId')
          .get();

      if (snapshot.exists) {
        debugPrint('✅ Reading progress loaded: $bookId');
        return snapshot.data();
      }
      debugPrint('⚠️ No reading progress found for $bookId');
      return null;
    } catch (e) {
      debugPrint('❌ Error fetching reading progress: $e');
      return null;
    }
  }

  // Recommendations
  Future<List<Book>> getRecommendedBooks(int age, String gender) async {
    try {
      final snapshot = await _firestore
          .collection('books')
          .where('recommendedAge', arrayContains: age)
          .limit(5)
          .get();

      debugPrint(
          '✅ ${snapshot.docs.length} recommended books fetched for age: $age');
      return snapshot.docs
          .map((doc) => Book.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      debugPrint('❌ Error fetching recommended books: $e');
      return [];
    }
  }
}
