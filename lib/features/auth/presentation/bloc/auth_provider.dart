import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/auth_remote_data_source.dart';
import '../../data/repositories/auth_repo.dart';
import 'auth_bloc.dart';

class AuthProvider {
  static AuthBloc create() {
    return AuthBloc(
      AuthRepo(
        AuthRemoteDataSource(
          DioClient.dio,
        ),
      ),
    );
  }
}