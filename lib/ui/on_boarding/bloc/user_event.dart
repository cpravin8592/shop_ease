abstract class UserEvent {}

class UserLoginEvent extends UserEvent {
  String email, password;

  UserLoginEvent({required this.email, required this.password});
}

class UserSignUpEvent extends UserEvent {
  String name, email, mobile, password;

  UserSignUpEvent({
    required this.name,
    required this.email,
    required this.mobile,
    required this.password,
  });
}
