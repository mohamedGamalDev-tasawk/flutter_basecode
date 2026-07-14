import 'package:firebase_auth/firebase_auth.dart';

/// Contract for user authentication.
abstract class FirebaseAuthService {
  // ── Email / Password ──────────────────────────────────────────────
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<UserCredential> signUpWithEmailAndPassword({
    required String email,
    required String password,
  });

  // ── Social Sign-In ────────────────────────────────────────────────
  Future<UserCredential> signInWithGoogle();

  Future<UserCredential> signInWithApple();

  // ── Phone Auth ────────────────────────────────────────────────────
  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required void Function(PhoneAuthCredential credential)
    verificationCompleted,
    required void Function(FirebaseAuthException e) verificationFailed,
    required void Function(String verificationId, int? resendToken) codeSent,
    required void Function(String verificationId) codeAutoRetrievalTimeout,
  });

  Future<UserCredential> signInWithPhoneCredential({
    required String verificationId,
    required String smsCode,
  });

  // ── Session ───────────────────────────────────────────────────────
  Future<void> signOut();
  Future<String?> getIdToken({bool forceRefresh = false});

  // ── User Profile ──────────────────────────────────────────────────
  User? get currentUser;
  Stream<User?> get authStateChanges;
  Stream<User?> get idTokenChanges;

  Future<void> updateDisplayName(String displayName);
  Future<void> updatePhotoURL(String photoURL);
  Future<void> updateEmail(String newEmail);
  Future<void> updatePassword(String newPassword);

  // ── Account Management ────────────────────────────────────────────
  Future<void> sendEmailVerification();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> deleteAccount();
  Future<void> reauthenticateWithCredential(AuthCredential credential);

  // ── Linked Providers ──────────────────────────────────────────────
  Future<UserCredential> linkWithCredential(AuthCredential credential);
  Future<List<UserInfo>> getLinkedProviders();
}
