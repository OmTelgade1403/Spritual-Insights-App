import 'package:flutter/material.dart';

// Stub class for Firebase Auth User
class FirebaseAuthUser {
  final String uid;
  final String? email;

  FirebaseAuthUser({required this.uid, required this.email});
}

class AuthProvider extends ChangeNotifier {
  FirebaseAuthUser? _user;
  String? _authError;
  bool _isLoading = false;

  FirebaseAuthUser? get user => _user;
  bool get isAuthenticated => _user != null;
  String? get authError => _authError;
  bool get isLoading => _isLoading;

  AuthProvider() {
    debugPrint('🔐 Auth provider initialized (web stub mode)');
  }

  Future<void> signUp(String email, String password) async {
    _isLoading = true;
    _authError = null;
    notifyListeners();
    try {
      // Stub implementation for web
      _user = FirebaseAuthUser(
        uid: 'stub_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
      );
      debugPrint('✅ Sign up successful for $email (web stub)');
    } catch (e) {
      _authError = e.toString();
      debugPrint('❌ Unexpected sign up error: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signIn(String email, String password) async {
    _isLoading = true;
    _authError = null;
    notifyListeners();
    try {
      // Stub implementation for web
      _user = FirebaseAuthUser(
        uid: 'stub_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
      );
      debugPrint('✅ Sign in successful for $email (web stub)');
    } catch (e) {
      _authError = e.toString();
      debugPrint('❌ Unexpected sign in error: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    try {
      _user = null;
      _authError = null;
      debugPrint('✅ Sign out successful');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Sign out error: $e');
      rethrow;
    }
  }

  Future<void> resetPassword(String email) async {
    _isLoading = true;
    _authError = null;
    notifyListeners();
    try {
      debugPrint('✅ Password reset email sent to $email (web stub)');
    } catch (e) {
      _authError = e.toString();
      debugPrint('❌ Unexpected password reset error: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // String _getAuthErrorMessage(String code) {
  //   switch (code) {
  //     case 'user-not-found':
  //       return 'User not found';
  //     case 'wrong-password':
  //       return 'Incorrect password';
  //     case 'email-already-in-use':
  //       return 'Email already registered';
  //     case 'weak-password':
  //       return 'Password too weak (min 6 characters)';
  //     case 'invalid-email':
  //       return 'Invalid email address';
  //     case 'operation-not-allowed':
  //       return 'Operation not allowed';
  //     case 'too-many-requests':
  //       return 'Too many attempts, try later';
  //     default:
  //       return 'Authentication error: $code';
  //   }
  // }
}
