import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepositoryInterface {
  Future<UserCredential?> signInWithGoogle();
  Future<void> signOut();
  User? getCurrentUser();
}
