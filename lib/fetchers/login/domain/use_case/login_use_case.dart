import 'package:injectable/injectable.dart';
import 'package:login/fetchers/login/data/model/full_user_info_model.dart';
import 'package:login/fetchers/login/domain/repository/user_repository.dart';

@LazySingleton()
class LoginUseCase {
  final UserRepository _userRepository;

  LoginUseCase(this._userRepository);

  Future<FullUserInfoModel> executeUserLogin(
      {required String email, required String password}) async {
    return await _userRepository.logIn(email: email, password: password);
  }
}
