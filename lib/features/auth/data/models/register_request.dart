class RegisterRequest {
  final String fullName;
  final String email;
  final String phoneNumber;
  final String password;
  final String city;
  final String district;
  final String? googleMapLink;

  RegisterRequest({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.city,
    required this.district,
    this.googleMapLink,
  });

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "email": email,
      "phoneNumber": phoneNumber,
      "password": password,
      "city": city,
      "district": district,
      "googleMapLink": googleMapLink,
    };
  }
}