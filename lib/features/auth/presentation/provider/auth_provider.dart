import 'package:flutter/material.dart';
import 'package:invengo/preferences/preference_handler.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/usecases/sign_in_usecase.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import '../../data/datasources/firebase_auth_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

class AuthProvider extends ChangeNotifier {
  final AuthRepository _repo;
  final SignInUseCase signInUseCase;
  final SignUpUseCase signUpUseCase;

  AppUser? user;
  bool isLoading = true;
  String? error;

  AuthProvider._(this._repo)
      : signInUseCase = SignInUseCase(_repo),
        signUpUseCase = SignUpUseCase(_repo) {
    _repo.authStateChanges().listen((u) {
      user = u;
      isLoading = false;
      notifyListeners();
    });
  }

  factory AuthProvider.create() {
    final ds = FirebaseAuthDataSource();
    final repo = AuthRepositoryImpl(ds);
    return AuthProvider._(repo);
  }

  Future<bool> signIn(String email, String password) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();
      final user = await signInUseCase.call(email, password);
      this.user = user;
      await PreferenceHandler.saveUserData(user.uid, user.displayName ?? '');
      return true;
    } on fb.FirebaseAuthException catch (e) {
      error = _mapAuthError(e);
      return false;
    } catch (e) {
      error = 'Terjadi kesalahan';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> signUp(String email, String password, {String? name, String? phone}) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();
      await signUpUseCase.call(email, password, name: name, phone: phone);
      return true;
    } on fb.FirebaseAuthException catch (e) {
      error = _mapAuthError(e);
      return false;
    } catch (e) {
      error = 'Terjadi kesalahan';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _repo.signOut();
  }

  String _mapAuthError(fb.FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Email tidak valid';
      case 'user-disabled':
        return 'Akun dinonaktifkan';
      case 'user-not-found':
        return 'Pengguna tidak ditemukan';
      case 'wrong-password':
        return 'Password salah';
      case 'email-already-in-use':
        return 'Email sudah terdaftar';
      case 'weak-password':
        return 'Password terlalu lemah';
      default:
        return 'Terjadi kesalahan: ${e.message}';
    }
  }
}