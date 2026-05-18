import 'package:login/fetchers/login/domain/entity/user_entity.dart';

class UserModel extends UserEntity{


  UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phone,
    required super.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        password: json["password"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "password": password,
      };
}
