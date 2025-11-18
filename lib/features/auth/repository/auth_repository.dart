import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/route_manager.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:territory_capture_app/core/routes/app_pages.dart';
import 'package:territory_capture_app/features/auth/repository/auth_repository_interface.dart';

class AuthRepository implements AuthRepositoryInterface {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  static bool isInitialize = false;

  Future<void> initSignIn() async {
    if (!isInitialize) {
      await _googleSignIn.initialize(
        serverClientId:
            '871936212782-oh3edqm0tcibeg4m45esi02qeg6be1nu.apps.googleusercontent.com',
      );
    }
    isInitialize = true;
  }

  @override
  Future<UserCredential?> signInWithGoogle() async {
    try {
      initSignIn();
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
      final idToken = googleUser.authentication.idToken;
      final authorizationClient = googleUser.authorizationClient;
      GoogleSignInClientAuthorization? authorization = await authorizationClient
          .authorizationForScopes(['email', 'profile']);
      final accessToken = authorization?.accessToken;
      if (accessToken == null) {
        final authorization2 = await authorizationClient.authorizationForScopes(
          ['email', 'profile'],
        );
        if (authorization2?.accessToken == null) {
          throw FirebaseAuthException(code: "error", message: "error");
        }
        authorization = authorization2;
      }
      final credential = GoogleAuthProvider.credential(
        accessToken: accessToken,
        idToken: idToken,
      );
      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);
      final User? users = userCredential.user;
      if (users != null) {
        final userDoc = FirebaseFirestore.instance
            .collection('users')
            .doc(users.uid);
        final docSnapshot = await userDoc.get();
        if (!docSnapshot.exists) {
          await userDoc.set({
            'uid': users.uid,
            'name': users.displayName ?? '',
            'email': users.email ?? '',
            'photoURL': users.photoURL ?? '',
            'provider': 'google',
            'createdAt': FieldValue.serverTimestamp(),
          });
        }
      }
      return userCredential;
    } catch (e) {
      Get.showSnackbar(
        const GetSnackBar(
          title: 'Sign In Error',
          message: 'An error occurred while signing in. Please try again.',
          duration: Duration(seconds: 3),
        ),
      );
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      Get.offAllNamed(Routes.splash);
    } catch (e) {
      Get.showSnackbar(
        const GetSnackBar(
          title: 'Sign Out Error',
          message: 'An error occurred while signing out. Please try again.',
          duration: Duration(seconds: 3),
        ),
      );

      throw e;
    }
  }

  @override
  User? getCurrentUser() {
    return _auth.currentUser;
  }
}
