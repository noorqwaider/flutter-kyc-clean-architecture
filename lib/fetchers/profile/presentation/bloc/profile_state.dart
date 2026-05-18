import 'package:login/fetchers/login/domain/entity/user_entity.dart';

abstract class ProfileState {}

class ProfileInitialState extends ProfileState {}

class ProfileLoadingState extends ProfileState {}

class ProfileSuccessState extends ProfileState {
  final UserEntity user;

  ProfileSuccessState(this.user);
}

class ProfileFailureState extends ProfileState {
  final String message;

  ProfileFailureState(this.message);
}

class ProfileUpdateLoadingState extends ProfileState {}

class ProfileUpdateSuccessState extends ProfileState {}

class ProfileUpdateFailureState extends ProfileState {
  final String message;

  ProfileUpdateFailureState(this.message);
}
