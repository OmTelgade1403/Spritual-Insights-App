class JapLog {
  final String id;
  final String userId;
  final int count;
  final String mantra;
  DateTime date;

  JapLog({
    required this.id,
    required this.userId,
    required this.count,
    required this.mantra,
    required this.date,
  });

  factory JapLog.fromMap(Map<String, dynamic> data, String id) {
    return JapLog(
      id: id,
      userId: data['userId'] ?? '',
      count: data['count'] ?? 0,
      mantra: data['mantra'] ?? 'Hare Krishna',
      date: DateTime.parse(data['date'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'count': count,
      'mantra': mantra,
      'date': date.toIso8601String(),
    };
  }
}
