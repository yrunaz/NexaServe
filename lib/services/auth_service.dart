import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  // Register a new user
  Future<String?> registerUser(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return null; // null means success
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return 'Password is too weak (use at least 6 characters).';
      } else if (e.code == 'email-already-in-use') {
        return 'An account already exists with this email.';
      } else if (e.code == 'invalid-email') {
        return 'Please enter a valid email address.';
      }
      return e.message ?? 'Registration failed.';
    } catch (e) {
      return 'An unexpected error occurred. Please try again.';
    }
  }

  // Log in an existing user
  Future<String?> loginUser(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return null; // null means success
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found' ||
          e.code == 'wrong-password' ||
          e.code == 'invalid-credential') {
        return 'Invalid email or password.';
      } else if (e.code == 'invalid-email') {
        return 'Please enter a valid email address.';
      }
      return e.message ?? 'Login failed.';
    } catch (e) {
      return 'An unexpected error occurred. Please try again.';
    }
  }

  // Log out current user
  Future<void> logoutUser() async {
    await _auth.signOut();
  }
}
