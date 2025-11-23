import '../entities/app_user.dart';

abstract class AuthRepository {
  Stream<AppUser?> authStateChanges();
  Future<AppUser> signUp(String email, String password, {String? name, String? phone});
  Future<AppUser> signIn(String email, String password);
  Future<void> signOut();
  AppUser? currentUser();

  Future<void> updateEmail(String newEmail);
  Future<void> updateDisplayName(String name);
}
