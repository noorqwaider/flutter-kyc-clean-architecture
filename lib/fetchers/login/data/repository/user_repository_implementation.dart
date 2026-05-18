import 'package:injectable/injectable.dart';
import 'package:login/fetchers/login/data/data_source/user_remote_data_source.dart';
import 'package:login/fetchers/login/data/model/full_user_info_model.dart';
import 'package:login/fetchers/login/domain/repository/user_repository.dart';

@LazySingleton(as: UserRepository)
class UserRepositoryImplementation implements UserRepository {
  final UserRemoteDataSource _dataSource;

  UserRepositoryImplementation(this._dataSource);

  @override
  Future<FullUserInfoModel> logIn(
      {required String email, required String password}) async {
    return await _dataSource.logIn(email: email, password: password);
  }

  @override
  Future<FullUserInfoModel> getUserProfile() async {
    return await _dataSource.getUserProfile();
  }

  @override
  Future<void> updateProfile(
      {required String name,
      required String email,
      required String phone}) async {
    return await _dataSource.updateProfile(
        name: name, email: email, phone: phone);
  }
}
