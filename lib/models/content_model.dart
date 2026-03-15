class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final String category;
  final String imageUrl;
  final String contentUrl;
  final List<String> chapters;
  final int totalChapters;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.category,
    required this.imageUrl,
    required this.contentUrl,
    required this.chapters,
    required this.totalChapters,
  });

  factory Book.fromMap(Map<String, dynamic> data, String id) {
    return Book(
      id: id,
      title: data['title'] ?? '',
      author: data['author'] ?? '',
      description: data['description'] ?? '',
      category: data['category'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      contentUrl: data['contentUrl'] ?? '',
      chapters: List<String>.from(data['chapters'] ?? []),
      totalChapters: data['totalChapters'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'author': author,
      'description': description,
      'category': category,
      'imageUrl': imageUrl,
      'contentUrl': contentUrl,
      'chapters': chapters,
      'totalChapters': totalChapters,
    };
  }
}

class DailyInspiration {
  final String id;
  final String verse;
  final String devanagariText;
  final String translation;
  final String meaning;
  final String source;
  final DateTime date;

  DailyInspiration({
    required this.id,
    required this.verse,
    required this.devanagariText,
    required this.translation,
    required this.meaning,
    required this.source,
    required this.date,
  });

  factory DailyInspiration.fromMap(Map<String, dynamic> data, String id) {
    return DailyInspiration(
      id: id,
      verse: data['verse'] ?? '',
      devanagariText: data['devanagariText'] ?? '',
      translation: data['translation'] ?? '',
      meaning: data['meaning'] ?? '',
      source: data['source'] ?? 'Bhagavad Gita',
      date: DateTime.parse(data['date'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'verse': verse,
      'devanagariText': devanagariText,
      'translation': translation,
      'meaning': meaning,
      'source': source,
      'date': date.toIso8601String(),
    };
  }
}
