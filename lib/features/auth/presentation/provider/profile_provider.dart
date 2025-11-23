import 'package:flutter/material.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileProvider extends ChangeNotifier {
  final ProfileRepository _repo;
  final GetProfileUseCase _getProfile;
  final UpdateProfileUseCase _updateProfile;

  UserProfile? profile;
  bool isLoading = false;
  String? error;

  ProfileProvider._(this._repo)
      : _getProfile = GetProfileUseCase(_repo),
        _updateProfile = UpdateProfileUseCase(_repo);

  factory ProfileProvider.create() {
    final repo = ProfileRepositoryImpl();
    return ProfileProvider._(repo);
  }

  Future<void> loadProfile(String uid) async {
    try {
      isLoading = true;
      notifyListeners();
      profile = await _getProfile.call(uid);
      error = null;
    } catch (e) {
      error = 'Gagal memuat profil';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Stream<UserProfile?> watchProfile(String uid) {
    return _repo.streamProfile(uid);
  }

  Future<bool> updateProfile(String uid, Map<String, dynamic> partial) async {
    try {
      isLoading = true;
      notifyListeners();
      await _updateProfile.call(uid, partial);
      error = null;
      return true;
    } catch (e) {
      error = 'Gagal update profil';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
