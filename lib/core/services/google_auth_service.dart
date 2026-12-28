
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  static Future<void>? _initialization;

  static Future<void> initialize() {
    return _initialization ??= _googleSignIn.initialize();
  }

  static Future<UserCredential> signInWithGoogle() async {
    await initialize();

    // Open Google account selection
    final googleUser = await _googleSignIn.authenticate();

    // Get Google authentication token
    final googleAuth = googleUser.authentication;

    // Create Firebase credential
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    // Sign in with Firebase
    return FirebaseAuth.instance.signInWithCredential(credential);
  }

  static Future<void> signOut() async {
    if (_initialization != null) {
      await _googleSignIn.signOut();
    }

    await FirebaseAuth.instance.signOut();
  }
}

