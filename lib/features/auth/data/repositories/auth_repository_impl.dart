import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<void> login(String email, String password) async {
    // لاحقاً بنربطه مع API
  }

  @override
  Future<void> register(String email, String password) async {
    // لاحقاً بنربطه مع API
  }
}