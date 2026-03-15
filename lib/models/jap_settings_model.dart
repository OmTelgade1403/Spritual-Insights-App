class JapSettings {
  final String userId;
  final String mantra;
  final int dailyTarget;
  final bool alarmEnabled;
  final int alarmHour;
  final int alarmMinute;
  final bool audioEnabled;
  final String audioUrl; // URL or path to audio file
  final DateTime createdAt;
  final DateTime updatedAt;

  JapSettings({
    required this.userId,
    this.mantra = 'Hare Krishna',
    this.dailyTarget = 108,
    this.alarmEnabled = false,
    this.alarmHour = 6,
    this.alarmMinute = 0,
    this.audioEnabled = false,
    this.audioUrl = '',
    required this.createdAt,
    required this.updatedAt,
  });

  factory JapSettings.empty(String userId) {
    final now = DateTime.now();
    return JapSettings(
      userId: userId,
      createdAt: now,
      updatedAt: now,
    );
  }

  factory JapSettings.fromMap(Map<String, dynamic> data, String userId) {
    return JapSettings(
      userId: userId,
      mantra: data['mantra'] ?? 'Hare Krishna',
      dailyTarget: data['dailyTarget'] ?? 108,
      alarmEnabled: data['alarmEnabled'] ?? false,
      alarmHour: data['alarmHour'] ?? 6,
      alarmMinute: data['alarmMinute'] ?? 0,
      audioEnabled: data['audioEnabled'] ?? false,
      audioUrl: data['audioUrl'] ?? '',
      createdAt: data['createdAt'] != null
          ? DateTime.parse(data['createdAt'])
          : DateTime.now(),
      updatedAt: data['updatedAt'] != null
          ? DateTime.parse(data['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'mantra': mantra,
      'dailyTarget': dailyTarget,
      'alarmEnabled': alarmEnabled,
      'alarmHour': alarmHour,
      'alarmMinute': alarmMinute,
      'audioEnabled': audioEnabled,
      'audioUrl': audioUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  JapSettings copyWith({
    String? mantra,
    int? dailyTarget,
    bool? alarmEnabled,
    int? alarmHour,
    int? alarmMinute,
    bool? audioEnabled,
    String? audioUrl,
  }) {
    return JapSettings(
      userId: userId,
      mantra: mantra ?? this.mantra,
      dailyTarget: dailyTarget ?? this.dailyTarget,
      alarmEnabled: alarmEnabled ?? this.alarmEnabled,
      alarmHour: alarmHour ?? this.alarmHour,
      alarmMinute: alarmMinute ?? this.alarmMinute,
      audioEnabled: audioEnabled ?? this.audioEnabled,
      audioUrl: audioUrl ?? this.audioUrl,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}
