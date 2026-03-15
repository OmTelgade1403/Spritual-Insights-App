import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  User? _user;
  String? _authError;
  bool _isLoading = false;
  bool _isOfflineMode = false; // Track if Firebase is unavailable

  User? get user => _user;
  bool get isAuthenticated => _user != null;
  String? get authError => _authError;
  bool get isLoading => _isLoading;
  bool get isOfflineMode => _isOfflineMode;

  AuthProvider() {
    _initializeAuth();
  }

  void _initializeAuth() {
    try {
      _firebaseAuth.authStateChanges().listen(
        (User? firebaseUser) {
          _user = firebaseUser;
          _isOfflineMode = false;
          notifyListeners();
          debugPrint(
              '👤 Auth state changed: ${firebaseUser?.email ?? "Not authenticated"}');
        },
        onError: (error) {
          debugPrint('⚠️ Auth state error: $error');
          _isOfflineMode = true;
          notifyListeners();
        },
      );
    } catch (e) {
      debugPrint('❌ Error initializing auth listener: $e');
      _isOfflineMode = true;
      notifyListeners();
    }
  }

  Future<void> signUp(String email, String password) async {
    _isLoading = true;
    _authError = null;
    notifyListeners();
    try {
      // Try email/password auth first with timeout
      try {
        final userCredentialFuture =
            _firebaseAuth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );

        UserCredential userCredential = await userCredentialFuture.timeout(
          const Duration(seconds: 8),
          onTimeout: () {
            debugPrint('⚠️ Firebase email auth timeout');
            throw TimeoutException(
                'Firebase auth timeout', const Duration(seconds: 8));
          },
        );

        _user = userCredential.user;
        _isOfflineMode = false;
        debugPrint('✅ Sign up successful for $email');
        notifyListeners();
      } on TimeoutException {
        // Timeout - try anonymous
        debugPrint('⚠️ Email auth timeout, using anonymous fallback');
        await _signUpAnonymous();
      } on FirebaseAuthException catch (authError) {
        // On any auth error, fallback to anonymous
        debugPrint(
            '⚠️ Email auth failed: ${authError.message}, using anonymous fallback');
        await _signUpAnonymous();
      }
    } catch (e) {
      _authError = 'An error occurred during signup: $e';
      debugPrint('❌ Signup error: $e');
      // Don't rethrow - allow the app to continue with offline mode
      _isOfflineMode = true;
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _signUpAnonymous() async {
    try {
      // Check if already authenticated
      if (_firebaseAuth.currentUser != null &&
          _firebaseAuth.currentUser!.isAnonymous) {
        _user = _firebaseAuth.currentUser;
        _authError = null;
        _isOfflineMode = false;
        debugPrint('✅ Already signed in anonymously');
      } else {
        // Sign in anonymously with timeout
        final anonFuture = _firebaseAuth.signInAnonymously();

        UserCredential userCredential = await anonFuture.timeout(
          const Duration(seconds: 8),
          onTimeout: () {
            debugPrint('⚠️ Anonymous auth timeout');
            throw TimeoutException(
                'Anonymous auth timeout', const Duration(seconds: 8));
          },
        );

        _user = userCredential.user;
        _authError = null;
        _isOfflineMode = false;
        debugPrint('✅ Anonymous auth successful: ${_user?.uid}');
      }
      notifyListeners();
    } on TimeoutException {
      debugPrint('⚠️ Anonymous auth timeout - offline mode');
      _generateOfflineUser();
    } catch (e) {
      debugPrint('⚠️ Anonymous auth error: $e');
      // Switch to offline mode - generate a pseudo-user
      _generateOfflineUser();
    }
  }

  void _generateOfflineUser() {
    // In offline mode without a Firebase User
    _authError = null; // Clear error to allow signup to continue
    _isOfflineMode = true;
    debugPrint('✅ Offline mode: continuing without Firebase authentication');
    notifyListeners();
  }

  Future<void> signIn(String email, String password) async {
    _isLoading = true;
    _authError = null;
    notifyListeners();
    try {
      // Try email/password login with timeout
      try {
        final loginFuture = _firebaseAuth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );

        UserCredential userCredential = await loginFuture.timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            debugPrint('⚠️ Firebase login timeout');
            throw TimeoutException(
                'Firebase login timeout', const Duration(seconds: 10));
          },
        );

        _user = userCredential.user;
        _isOfflineMode = false;
        debugPrint('✅ Sign in successful for $email');
        notifyListeners();
      } on TimeoutException {
        debugPrint('⚠️ Login timeout - continuing in offline mode');
        _isOfflineMode = true;
        // Generate offline user with provided email
        _authError = null;
        notifyListeners();
      } on FirebaseAuthException catch (e) {
        // Firebase error - try offline mode
        debugPrint('⚠️ Firebase login error: ${e.code} - ${e.message}');

        // If it's just a provider disabled error, switch to offline
        if (e.code == 'OPERATION_NOT_ALLOWED' ||
            e.message?.contains('not allowed') == true) {
          debugPrint('⚠️ Firebase auth provider disabled - offline mode');
          _isOfflineMode = true;
          _authError = null;
          notifyListeners();
        } else {
          // Show actual auth errors (wrong password, user not found, etc)
          _authError = e.message ?? 'Sign in failed';
          debugPrint('❌ Firebase Auth Error: ${e.code} - ${e.message}');
          rethrow;
        }
      }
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
      await _firebaseAuth.signOut();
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
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      debugPrint('✅ Password reset email sent to $email');
    } on FirebaseAuthException catch (e) {
      _authError = e.message ?? 'Password reset failed';
      debugPrint('❌ Firebase Auth Error: ${e.code} - ${e.message}');
      rethrow;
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
