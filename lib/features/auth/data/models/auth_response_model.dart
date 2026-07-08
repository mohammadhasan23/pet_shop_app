class AuthResponseModel {
  final int userId;
  final String fullName;
  final String email;
  final String token;

  AuthResponseModel({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.token,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      userId: json['userId'],
      fullName: json['fullName'],
      email: json['email'],
      token: json['token'],
    );
  }
}