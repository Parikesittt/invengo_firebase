import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource dataSource;
  AuthRepositoryImpl(this.dataSource);

  AppUser? _mapFbUserToAppUser(fb.User? u) {
    if (u == null) return null;
    return AppUser(uid: u.uid, email: u.email, displayName: u.displayName);
  }

  @override
  Stream<AppUser?> authStateChanges() =>
      dataSource.authStateChanges().map(_mapFbUserToAppUser);

  @override
  Future<AppUser> signIn(String email, String password) async {
    final cred = await dataSource.signIn(email, password);
    final u = cred.user!;
    return AppUser(uid: u.uid, email: u.email, displayName: u.displayName);
  }

  @override
  Future<AppUser> signUp(
    String email,
    String password, {
    String? name,
    String? phone,
  }) async {
    final cred = await dataSource.signUp(email, password);
    final u = cred.user!;
    if (name != null && name.isNotEmpty) {
      await u.updateDisplayName(name);
    }
    // create profile doc
    await dataSource.createUserDocument(u.uid, {
      'email': u.email,
      'name': name ?? u.displayName ?? '',
      'phone': phone ?? u.phoneNumber ?? '',
      'createdAt': FieldValue.serverTimestamp(),
    });
    await u.reload();
    final refreshed = dataSource.currentUser;
    return AppUser(
      uid: refreshed!.uid,
      email: refreshed.email,
      displayName: refreshed.displayName,
    );
  }

  @override
  Future<void> signOut() => dataSource.signOut();

  @override
  AppUser? currentUser() => _mapFbUserToAppUser(dataSource.currentUser);

  @override
  Future<void> updateEmail(String newEmail) async {
    final u = dataSource.currentUser;
    if (u == null) throw Exception('No user');
    await u.verifyBeforeUpdateEmail(newEmail);
    await u.reload();
  }

  @override
  Future<void> updateDisplayName(String name) async {
    final u = dataSource.currentUser;
    if (u == null) throw Exception('No user');
    await u.updateDisplayName(name);
    await u.reload();
  }
}
