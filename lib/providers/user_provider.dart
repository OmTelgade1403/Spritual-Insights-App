import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import 'dart:async';

class UserProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _currentUser;
  List<User> _leaderboard = [];
  bool _isFirestoreAvailable = true;

  User? get currentUser => _currentUser;
  List<User> get leaderboard => _leaderboard;
  bool get isFirestoreAvailable => _isFirestoreAvailable;

  Future<void> createUser(User user) async {
    try {
      _currentUser = user;
      debugPrint('✅ User created: ${user.email}');

      // Try to save to Firestore with timeout
      try {
        final firestoreFuture =
            _firestore.collection('users').doc(user.uid).set(user.toMap());

        await firestoreFuture.timeout(
          const Duration(seconds: 6),
          onTimeout: () {
            debugPrint('⚠️ Firestore save timeout');
          },
        );

        _isFirestoreAvailable = true;
        debugPrint('✅ User saved to Firestore database');
      } on TimeoutException {
        debugPrint('⚠️ Firestore timeout - stored locally');
        _isFirestoreAvailable = false;
        // Continue with local storage
      } catch (firestoreError) {
        debugPrint(
            '⚠️ Firestore unavailable, storing locally: $firestoreError');
        _isFirestoreAvailable = false;
        // Continue with local storage - don't fail
      }
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Error creating user: $e');
      // Set the user anyway for offline mode
      _currentUser = user;
      _isFirestoreAvailable = false;
      notifyListeners();
    }
  }

  Future<void> fetchUser(String uid) async {
    try {
      try {
        final snapshot = await _firestore.collection('users').doc(uid).get();

        if (snapshot.exists) {
          _currentUser = User.fromMap(
            snapshot.data() as Map<String, dynamic>,
            uid,
          );
          _isFirestoreAvailable = true;
          debugPrint('✅ User fetched from Firestore: ${_currentUser?.email}');
          notifyListeners();
        } else {
          debugPrint('⚠️ User document not found: $uid');
        }
      } catch (firestoreError) {
        debugPrint('⚠️ Firestore fetch failed: $firestoreError');
        _isFirestoreAvailable = false;
        // Don't fail - just log the error
      }
    } catch (e) {
      debugPrint('❌ Error fetching user: $e');
    }
  }

  Future<void> updateUser(String uid, Map<String, dynamic> data) async {
    try {
      try {
        await _firestore.collection('users').doc(uid).update(data);
        _isFirestoreAvailable = true;
        debugPrint('✅ User updated in Firestore: $uid');
      } catch (firestoreError) {
        debugPrint('⚠️ Firestore update failed: $firestoreError');
        _isFirestoreAvailable = false;
        // Continue without failing
      }

      if (_currentUser != null) {
        await fetchUser(uid);
      }
    } catch (e) {
      debugPrint('Error updating user: $e');
      // Don't rethrow - allow offline operation
    }
  }

  Future<void> fetchLeaderboard() async {
    try {
      final snapshot = await _firestore
          .collection('users')
          .orderBy('totalJapCount', descending: true)
          .limit(10)
          .get();

      _leaderboard =
          snapshot.docs.map((doc) => User.fromMap(doc.data(), doc.id)).toList();

      debugPrint('✅ Leaderboard fetched: ${_leaderboard.length} users');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Error fetching leaderboard: $e');
    }
  }

  Future<void> updateStreak(String uid) async {
    try {
      final today = DateTime.now();

      final snapshot = await _firestore.collection('users').doc(uid).get();
      final lastSeen = snapshot.data()?['lastSeen'];

      if (lastSeen != null) {
        final lastSeenDate = DateTime.parse(lastSeen);
        final daysDifference = today.difference(lastSeenDate).inDays;

        if (daysDifference == 1) {
          // Continue streak
          await _firestore.collection('users').doc(uid).update({
            'streakCount': FieldValue.increment(1),
            'lastSeen': today.toIso8601String(),
          });
        } else if (daysDifference > 1) {
          // Reset streak
          await _firestore.collection('users').doc(uid).update({
            'streakCount': 1,
            'lastSeen': today.toIso8601String(),
          });
        }
      } else {
        // First time
        await _firestore.collection('users').doc(uid).update({
          'streakCount': 1,
          'lastSeen': today.toIso8601String(),
        });
      }

      await fetchUser(uid);
    } catch (e) {
      debugPrint('❌ Error updating streak: $e');
      debugPrint(e.toString());
    }
  }
}
