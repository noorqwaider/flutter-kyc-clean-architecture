import 'package:injectable/injectable.dart';
import 'package:login/fetchers/login/data/model/full_user_info_model.dart';
import 'package:login/fetchers/login/domain/repository/user_repository.dart';

@lazySingleton
class GetUserProfileUseCase {
  final UserRepository repository;

  GetUserProfileUseCase(this.repository);

  Future<FullUserInfoModel> execute() {
    return repository.getUserProfile();
  }
}
