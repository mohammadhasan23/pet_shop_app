import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import '../../../../core/storage/token_storage.dart';
import '../../data/repositories/auth_repo.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepo authRepo;

  AuthBloc(this.authRepo) : super(AuthInitial()) {
    on<LoginEvent>(_login);
    on<RegisterEvent>(_register);
  }

  Future<void> _login(
      LoginEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoading());

    try {
      final result = await authRepo.login(
        email: event.email,
        password: event.password,
      );

      await TokenStorage.saveToken(result.token);

      final decodedToken = JwtDecoder.decode(result.token);

      final role =
          decodedToken['http://schemas.microsoft.com/ws/2008/06/identity/claims/role']
              ?.toString() ??
              'User';

      emit(
        AuthSuccess(
          userId: result.userId,
          fullName: result.fullName,
          email: result.email,
          token: result.token,
          role: role,
        ),
      );
    } catch (e) {
      final message = e.toString().replaceFirst('Exception: ', '');
      emit(AuthError(message));
    }
  }

  Future<void> _register(
      RegisterEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoading());

    try {
      final result = await authRepo.register(
        fullName: event.fullName,
        email: event.email,
        phoneNumber: event.phoneNumber,
        password: event.password,
        city: event.city,
        district: event.district,
        googleMapLink: event.googleMapLink,
      );

      await TokenStorage.saveToken(result.token);

      final decodedToken = JwtDecoder.decode(result.token);

      final role =
          decodedToken['http://schemas.microsoft.com/ws/2008/06/identity/claims/role']
              ?.toString() ??
              'User';

      emit(
        AuthSuccess(
          userId: result.userId,
          fullName: result.fullName,
          email: result.email,
          token: result.token,
          role: role,
        ),
      );
    } catch (e) {
      final message = e.toString().replaceFirst('Exception: ', '');
      emit(AuthError(message));
    }
  }
}