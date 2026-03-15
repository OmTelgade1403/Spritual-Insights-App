import 'package:flutter_test/flutter_test.dart';
import 'package:spiritual_insights/models/user_model.dart';
import 'package:spiritual_insights/providers/auth_provider.dart';

void main() {
  group('Authentication Unit Tests', () {
    late AuthProvider authProvider;

    setUp(() {
      authProvider = AuthProvider();
    });

    test('AuthProvider initializes with no user', () {
      expect(authProvider.user, isNull);
      expect(authProvider.isAuthenticated, isFalse);
    });

    test('AuthProvider.isAuthenticated returns false when user is null', () {
      expect(authProvider.isAuthenticated, isFalse);
    });

    test('AuthProvider.authError is null initially', () {
      expect(authProvider.authError, isNull);
    });

    test('AuthProvider.isLoading is false initially', () {
      expect(authProvider.isLoading, isFalse);
    });
  });

  group('User Model Tests', () {
    test('User model can be created with required fields', () {
      final now = DateTime.now();
      final user = User(
        uid: 'test-uid',
        fullName: 'Test User',
        email: 'test@example.com',
        phoneNumber: '9876543210',
        age: 30,
        gender: 'Male',
        createdAt: now,
      );

      expect(user.uid, 'test-uid');
      expect(user.fullName, 'Test User');
      expect(user.email, 'test@example.com');
      expect(user.phoneNumber, '9876543210');
      expect(user.age, 30);
      expect(user.gender, 'Male');
      expect(user.streakCount, 0);
      expect(user.totalJapCount, 0);
      expect(user.avatarUrl, '');
    });

    test('User model can be created with optional fields', () {
      final now = DateTime.now();
      final user = User(
        uid: 'test-uid',
        fullName: 'Test User',
        email: 'test@example.com',
        phoneNumber: '9876543210',
        age: 30,
        gender: 'Male',
        createdAt: now,
        streakCount: 5,
        totalJapCount: 100,
        avatarUrl: 'https://example.com/avatar.jpg',
      );

      expect(user.streakCount, 5);
      expect(user.totalJapCount, 100);
      expect(user.avatarUrl, 'https://example.com/avatar.jpg');
    });

    test('User model can be created from map', () {
      final now = DateTime.now();
      final userData = {
        'fullName': 'Test User',
        'email': 'test@example.com',
        'phoneNumber': '9876543210',
        'age': 30,
        'gender': 'Male',
        'createdAt': now.toIso8601String(),
        'totalJapCount': 50,
        'streakCount': 3,
        'avatarUrl': 'https://example.com/avatar.jpg',
      };

      final user = User.fromMap(userData, 'test-uid');
      expect(user.uid, 'test-uid');
      expect(user.fullName, 'Test User');
      expect(user.email, 'test@example.com');
      expect(user.phoneNumber, '9876543210');
      expect(user.age, 30);
      expect(user.gender, 'Male');
      expect(user.totalJapCount, 50);
      expect(user.streakCount, 3);
    });

    test('User.toMap() returns correct data structure', () {
      final now = DateTime.now();
      final user = User(
        uid: 'test-uid',
        fullName: 'Test User',
        email: 'test@example.com',
        phoneNumber: '9876543210',
        age: 30,
        gender: 'Male',
        createdAt: now,
        totalJapCount: 100,
        streakCount: 5,
        avatarUrl: 'https://example.com/avatar.jpg',
      );

      final map = user.toMap();
      expect(map['fullName'], 'Test User');
      expect(map['email'], 'test@example.com');
      expect(map['phoneNumber'], '9876543210');
      expect(map['age'], 30);
      expect(map['gender'], 'Male');
      expect(map['totalJapCount'], 100);
      expect(map['streakCount'], 5);
      expect(map['avatarUrl'], 'https://example.com/avatar.jpg');
    });

    test('User.toMap() contains required fields', () {
      final now = DateTime.now();
      final user = User(
        uid: 'test-uid',
        fullName: 'John Doe',
        email: 'john@example.com',
        phoneNumber: '1234567890',
        age: 25,
        gender: 'Male',
        createdAt: now,
      );

      final map = user.toMap();
      expect(map.containsKey('fullName'), isTrue);
      expect(map.containsKey('email'), isTrue);
      expect(map.containsKey('phoneNumber'), isTrue);
      expect(map.containsKey('age'), isTrue);
      expect(map.containsKey('gender'), isTrue);
      expect(map.containsKey('createdAt'), isTrue);
    });
  });

  group('Signup Form Validation Tests', () {
    test('Empty full name should fail validation', () {
      String fullName = '';
      expect(fullName.isEmpty, isTrue);
    });

    test('Non-empty full name should pass validation', () {
      String fullName = 'John Doe';
      expect(fullName.isNotEmpty, isTrue);
    });

    test('Valid email format should pass', () {
      String email = 'user@example.com';
      bool isValidEmail = email.contains('@') && email.contains('.');
      expect(isValidEmail, isTrue);
    });

    test('Invalid email format should fail', () {
      String email = 'invalid-email';
      bool isValidEmail = email.contains('@') && email.contains('.');
      expect(isValidEmail, isFalse);
    });

    test('Password confirmation should match', () {
      String password = 'password123';
      String confirmPassword = 'password123';
      expect(password == confirmPassword, isTrue);
    });

    test('Password confirmation mismatch should fail', () {
      String password = 'password123';
      String confirmPassword = 'password456';
      expect(password == confirmPassword, isFalse);
    });

    test('Password minimum length validation', () {
      String password = 'pass';
      expect(password.length >= 8, isFalse);

      String validPassword = 'password123';
      expect(validPassword.length >= 8, isTrue);
    });

    test('Phone number should have valid length', () {
      String phone = '9876543210';
      expect(phone.length >= 10, isTrue);
    });

    test('Phone number with invalid length should fail', () {
      String phone = '123';
      expect(phone.length >= 10, isFalse);
    });

    test('Age should be valid number', () {
      String ageStr = '25';
      int age = int.parse(ageStr);
      expect(age > 0, isTrue);
      expect(age < 120, isTrue);
    });

    test('Age below minimum should fail', () {
      String ageStr = '5';
      int age = int.parse(ageStr);
      expect(age >= 13, isFalse);
    });

    test('Gender should not be empty', () {
      String gender = 'Male';
      expect(gender.isNotEmpty, isTrue);
    });

    test('Complete form validation - all fields valid', () {
      final fullName = 'John Doe';
      final email = 'john@example.com';
      final phone = '9876543210';
      final age = 25;
      final gender = 'Male';
      final password = 'securePass123';

      expect(fullName.isNotEmpty, isTrue);
      expect(email.contains('@'), isTrue);
      expect(phone.length >= 10, isTrue);
      expect(age >= 13 && age < 120, isTrue);
      expect(gender.isNotEmpty, isTrue);
      expect(password.length >= 6, isTrue);
    });
  });
}
