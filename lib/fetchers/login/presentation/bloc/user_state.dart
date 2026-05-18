abstract class UserState {}

class UserInitialState extends UserState {}

class UserLoadingState extends UserState {}

class UserSuccessState extends UserState {
  final String message;

  UserSuccessState(this.message);
}

class UserFailureState extends UserState {
  final String message;

  UserFailureState(this.message);
}
