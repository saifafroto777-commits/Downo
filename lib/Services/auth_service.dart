import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../Model/app_user.dart';
import 'firebase_service.dart';
import 'local_storage.dart';

/// خطأ في التسجيل، جواه كود بنترجمه في الشاشة.
class AuthException implements Exception {
  const AuthException(this.code);

  final String code;
}

/// تسجيل الدخول وإنشاء الحساب.
///
/// لو فايربيز متوصلة بنستخدم FirebaseAuth، ولو لأ بنشتغل في الوضع
/// التجريبي: أي بريد صحيح وأي كلمة مرور 6 حروف أو أكتر بتقبل،
/// والمستخدم بيتحفظ على الجهاز.
class AuthService {
  AuthService({required this.storage});

  final LocalStorage storage;

  bool get isFirebaseReady => FirebaseBootstrap.isReady;

  /// بيرجع المستخدم المحفوظ، أو null لو مفيش حد مسجل دخول.
  Future<AppUser?> restoreSession() async {
    if (isFirebaseReady) {
      final User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        return null;
      }
      return AppUser(
        id: user.uid,
        name: user.displayName ?? _nameFromEmail(user.email ?? ''),
        email: user.email ?? '',
      );
    }
    return storage.loadUser();
  }

  Future<AppUser> signIn({required String email, required String password}) async {
    if (!isFirebaseReady) {
      return _demoSignIn(email: email, password: password);
    }
    try {
      final UserCredential credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      final User user = credential.user!;
      return AppUser(
        id: user.uid,
        name: user.displayName ?? _nameFromEmail(email),
        email: user.email ?? email,
      );
    } on FirebaseAuthException catch (error) {
      throw AuthException(_mapCode(error.code));
    } catch (_) {
      throw const AuthException('network');
    }
  }

  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    if (!isFirebaseReady) {
      return _demoSignIn(email: email, password: password, name: name);
    }
    try {
      final UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      final User user = credential.user!;
      await user.updateDisplayName(name);
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set(
        <String, dynamic>{
          'name': name,
          'email': email,
          'createdAt': FieldValue.serverTimestamp(),
        },
      );
      return AppUser(id: user.uid, name: name, email: email);
    } on FirebaseAuthException catch (error) {
      throw AuthException(_mapCode(error.code));
    } catch (_) {
      throw const AuthException('network');
    }
  }

  Future<void> signOut() async {
    if (isFirebaseReady) {
      await FirebaseAuth.instance.signOut();
    }
    await storage.clearUser();
  }

  Future<AppUser> _demoSignIn({
    required String email,
    required String password,
    String? name,
  }) async {
    if (!email.contains('@') || password.length < 6) {
      throw const AuthException('wrong-password');
    }
    final AppUser user = AppUser(
      id: 'demo-${email.hashCode}',
      name: (name == null || name.trim().isEmpty) ? _nameFromEmail(email) : name,
      email: email,
      isDemo: true,
    );
    await storage.saveUser(user);
    return user;
  }

  /// boda@mail.com -> Boda
  String _nameFromEmail(String email) {
    final String beforeAt = email.split('@').first;
    if (beforeAt.isEmpty) {
      return 'Dwano';
    }
    return beforeAt[0].toUpperCase() + beforeAt.substring(1);
  }

  String _mapCode(String code) {
    switch (code) {
      case 'invalid-email':
        return 'invalid-email';
      case 'user-not-found':
        return 'user-not-found';
      case 'wrong-password':
      case 'invalid-credential':
        return 'wrong-password';
      case 'email-already-in-use':
        return 'email-in-use';
      case 'weak-password':
        return 'weak-password';
      case 'network-request-failed':
        return 'network';
      default:
        return 'unknown';
    }
  }
}
