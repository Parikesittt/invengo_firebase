import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final FirebaseFirestore _firestore;
  ProfileRepositoryImpl({FirebaseFirestore? firestore}) : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<void> createProfile(String uid, Map<String, dynamic> profile) {
    return _firestore.collection('users').doc(uid).set(profile, SetOptions(merge: true));
  }

  @override
  Future<UserProfile?> getProfile(String uid) async {
    final snap = await _firestore.collection('users').doc(uid).get();
    if (!snap.exists) return null;
    return UserProfile.fromMap(uid, snap.data());
  }

  @override
  Stream<UserProfile?> streamProfile(String uid) {
    return _firestore.collection('users').doc(uid).snapshots().map((snap) {
      if (!snap.exists) return null;
      return UserProfile.fromMap(uid, snap.data());
    });
  }

  @override
  Future<void> updateProfile(String uid, Map<String, dynamic> partial) {
    return _firestore.collection('users').doc(uid).update(partial);
  }
}
