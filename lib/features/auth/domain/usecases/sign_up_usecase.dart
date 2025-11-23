
import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class SignUpUseCase {
  final AuthRepository repository;
  SignUpUseCase(this.repository);

  Future<AppUser> call(String email, String password, {String? name, String? phone}) {
    return repository.signUp(email, password, name: name, phone: phone);
  }
}
