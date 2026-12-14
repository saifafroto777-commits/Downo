import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Model/app_user.dart';
import '../../Services/auth_service.dart';

enum AuthStatus { unknown, signedOut, signedIn }

/// حالة تسجيل الدخول.
class AuthState {
  const AuthState({
    this.status = AuthStatus.unknown,
    this.user,
    this.loading = false,
    this.errorCode,
  });

  final AuthStatus status;
  final AppUser? user;
  final bool loading;

  /// كود الخطأ اللي بنترجمه في الشاشة بـ AppStrings.authMessage
  final String? errorCode;

  bool get isSignedIn => status == AuthStatus.signedIn;

  AuthState copyWith({
    AuthStatus? status,
    AppUser? user,
    bool? loading,
    String? errorCode,
    bool clearError = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      loading: loading ?? this.loading,
      errorCode: clearError ? null : (errorCode ?? this.errorCode),
    );
  }
}

/// الـ ViewModel بتاع الدخول: بيسأل AuthService وينقل الحالة للشاشة.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._service) : super(const AuthState());

  final AuthService _service;

  Future<void> checkSession() async {
    final AppUser? user = await _service.restoreSession();
    if (user == null) {
      emit(const AuthState(status: AuthStatus.signedOut));
    } else {
      emit(AuthState(status: AuthStatus.signedIn, user: user));
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final AppUser user = await _service.signIn(email: email, password: password);
      emit(AuthState(status: AuthStatus.signedIn, user: user));
    } on AuthException catch (error) {
      emit(state.copyWith(loading: false, errorCode: error.code));
    } catch (_) {
      emit(state.copyWith(loading: false, errorCode: 'unknown'));
    }
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final AppUser user = await _service.signUp(
        name: name,
        email: email,
        password: password,
      );
      emit(AuthState(status: AuthStatus.signedIn, user: user));
    } on AuthException catch (error) {
      emit(state.copyWith(loading: false, errorCode: error.code));
    } catch (_) {
      emit(state.copyWith(loading: false, errorCode: 'unknown'));
    }
  }

  Future<void> signOut() async {
    await _service.signOut();
    emit(const AuthState(status: AuthStatus.signedOut));
  }

  void clearError() {
    emit(state.copyWith(clearError: true));
  }
}
