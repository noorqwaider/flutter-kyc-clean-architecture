import 'package:login/fetchers/login/data/model/full_user_info_model.dart';

abstract class UserRepository {
  Future<FullUserInfoModel> logIn(
      {required String email, required String password});

  Future<FullUserInfoModel> getUserProfile();

  Future<void> updateProfile(
      {required String name, required String email, required String phone});
}
