import 'dart:convert';
import 'package:login/fetchers/login/data/model/user_model.dart';
import 'package:login/fetchers/login/domain/entity/full_user_info_entity.dart';

FullUserInfoModel fullUserInfoModelFromJson(String str) =>
    FullUserInfoModel.fromJson(json.decode(str));

String fullUserInfoModelToJson(FullUserInfoModel data) =>
    json.encode(data.toJson());

class FullUserInfoModel extends FullUserInfoEntity {
  FullUserInfoModel({
    required super.success,
    required super.message,
    required super.user,
  });

  factory FullUserInfoModel.fromJson(Map<String, dynamic> json) =>
      FullUserInfoModel(
        success: json["success"],
        message: json["message"],
        user: UserModel.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "user": user,
      };
}
