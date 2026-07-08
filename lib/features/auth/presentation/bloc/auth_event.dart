abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  LoginEvent({
    required this.email,
    required this.password,
  });
}

class RegisterEvent extends AuthEvent {
  final String fullName;
  final String email;
  final String phoneNumber;
  final String password;
  final String city;
  final String district;
  final String? googleMapLink;

  RegisterEvent({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.city,
    required this.district,
    this.googleMapLink,
  });
}