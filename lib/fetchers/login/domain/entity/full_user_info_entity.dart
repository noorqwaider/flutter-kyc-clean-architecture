import 'package:login/fetchers/login/domain/entity/user_entity.dart';


class FullUserInfoEntity {
  bool success;
  String message;
  UserEntity user;

  FullUserInfoEntity({
    required this.success,
    required this.message,
    required this.user,
  });
}
