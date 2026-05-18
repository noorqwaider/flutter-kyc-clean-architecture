abstract class UserEvent {}

class UserLogInEvent extends UserEvent {
  final String email;
  final String password;

  UserLogInEvent(this.email, this.password);
}
