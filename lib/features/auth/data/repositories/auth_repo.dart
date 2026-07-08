import '../datasources/auth_remote_data_source.dart';
import '../models/auth_response_model.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';

class AuthRepo {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepo(this.remoteDataSource);

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    return await remoteDataSource.login(
      LoginRequest(
        email: email,
        password: password,
      ),
    );
  }

  Future<AuthResponseModel> register({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
    required String city,
    required String district,
    String? googleMapLink,
  }) async {
    return await remoteDataSource.register(
      RegisterRequest(
        fullName: fullName,
        email: email,
        phoneNumber: phoneNumber,
        password: password,
        city: city,
        district: district,
        googleMapLink: googleMapLink,
      ),
    );
  }
}