import 'package:injectable/injectable.dart';
import 'package:login/fetchers/login/domain/repository/user_repository.dart';

@lazySingleton
class UpdateProfileUseCase {
  final UserRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<void> execute(
      {required String name, required String email, required String phone}) {
    return repository.updateProfile(name: name, email: email, phone: phone);
  }
}
