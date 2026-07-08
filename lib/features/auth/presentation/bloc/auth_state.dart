abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final int userId;
  final String fullName;
  final String email;
  final String token;
  final String role;

  AuthSuccess({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.token,
    required this.role,
  });
}

class AuthError extends AuthState {
  final String message;

  AuthError(this.message);
}