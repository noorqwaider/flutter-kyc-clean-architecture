import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:login/fetchers/login/data/model/full_user_info_model.dart';

@LazySingleton()
class UserRemoteDataSource {
  final Uri url =
      Uri.parse('https://mocki.io/v1/77d5c3de-b0d1-45da-a278-d84cf8503bb0');

  Future<FullUserInfoModel> logIn({
    required String email,
    required String password,
  }) async {
    final http.Response response = await http.get(url);

    debugPrint(response.statusCode.toString());
    debugPrint(response.body);

    if (response.statusCode == 200) {
      final Map<String, dynamic> myResponse = jsonDecode(response.body);

      final userEmail = myResponse['user']['email'];
      final userPassword = myResponse['user']['password'];

      if (email != userEmail || password != userPassword) {
        throw Exception("Invalid email or password");
      }

      return FullUserInfoModel.fromJson(myResponse);
    } else {
      throw Exception('Failed to login');
    }
  }

  Future<FullUserInfoModel> getUserProfile() async {
    final http.Response response = await http.get(url);

    debugPrint(response.statusCode.toString());
    debugPrint(response.body);

    if (response.statusCode == 200) {
      final Map<String, dynamic> myResponse = jsonDecode(response.body);
      return FullUserInfoModel.fromJson(myResponse);
    } else {
      throw Exception('Failed to load profile');
    }
  }

  Future<void> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    if (name.isEmpty || email.isEmpty || phone.isEmpty) {
      throw Exception("Update failed");
    }

    await Future.delayed(const Duration(seconds: 2));
  }
}
