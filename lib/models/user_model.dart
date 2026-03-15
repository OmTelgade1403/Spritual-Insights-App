class User {
  final String uid;
  final String fullName;
  final String email;
  final String phoneNumber;
  final int age;
  final String gender;
  final int streakCount;
  final int totalJapCount;
  final DateTime createdAt;
  final String avatarUrl;

  User({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.age,
    required this.gender,
    this.streakCount = 0,
    this.totalJapCount = 0,
    required this.createdAt,
    this.avatarUrl = '',
  });

  factory User.fromMap(Map<String, dynamic> data, String uid) {
    return User(
      uid: uid,
      fullName: data['fullName'] ?? '',
      email: data['email'] ?? '',
      phoneNumber: data['phoneNumber'] ?? '',
      age: data['age'] ?? 0,
      gender: data['gender'] ?? '',
      streakCount: data['streakCount'] ?? 0,
      totalJapCount: data['totalJapCount'] ?? 0,
      createdAt: DateTime.parse(
        data['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      avatarUrl: data['avatarUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'age': age,
      'gender': gender,
      'streakCount': streakCount,
      'totalJapCount': totalJapCount,
      'createdAt': createdAt.toIso8601String(),
      'avatarUrl': avatarUrl,
    };
  }
}
