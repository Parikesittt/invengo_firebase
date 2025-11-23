import '../entities/user_profile.dart';

abstract class ProfileRepository {
  Future<void> createProfile(String uid, Map<String, dynamic> profile);
  Future<void> updateProfile(String uid, Map<String, dynamic> partial);
  Future<UserProfile?> getProfile(String uid);
  Stream<UserProfile?> streamProfile(String uid);
}