import 'package:dio/dio.dart';

import '../models/auth_response_model.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource(this.dio);

  Future<AuthResponseModel> login(LoginRequest request) async {
    try {
      final response = await dio.post(
        'Auth/login',
        data: request.toJson(),
      );

      print('========== LOGIN RESPONSE ==========');
      print('STATUS CODE: ${response.statusCode}');
      print('DATA: ${response.data}');
      print('===================================');

      final data = response.data;

      if (data is Map<String, dynamic>) {
        if (data['success'] == true) {
          return AuthResponseModel.fromJson(data['data']);
        } else {
          throw Exception(data['message'] ?? 'فشل تسجيل الدخول');
        }
      } else {
        throw Exception('صيغة الرد من السيرفر غير صحيحة');
      }
    } on DioException catch (e) {
      print('========== LOGIN DIO ERROR ==========');
      print('TYPE: ${e.type}');
      print('MESSAGE: ${e.message}');
      print('STATUS CODE: ${e.response?.statusCode}');
      print('RESPONSE DATA: ${e.response?.data}');
      print('====================================');

      throw Exception(_handleDioError(e));
    } catch (e) {
      print('========== LOGIN GENERAL ERROR ==========');
      print(e);
      print('=========================================');

      final message = e.toString().replaceFirst('Exception: ', '');
      throw Exception(message);
    }
  }

  Future<AuthResponseModel> register(RegisterRequest request) async {
    try {
      final response = await dio.post(
        'Auth/register',
        data: request.toJson(),
      );

      print('========== REGISTER RESPONSE ==========');
      print('STATUS CODE: ${response.statusCode}');
      print('DATA: ${response.data}');
      print('======================================');

      final data = response.data;

      if (data is Map<String, dynamic>) {
        if (data['success'] == true) {
          return AuthResponseModel.fromJson(data['data']);
        } else {
          throw Exception(data['message'] ?? 'فشل إنشاء الحساب');
        }
      } else {
        throw Exception('صيغة الرد من السيرفر غير صحيحة');
      }
    } on DioException catch (e) {
      print('========== REGISTER DIO ERROR ==========');
      print('TYPE: ${e.type}');
      print('MESSAGE: ${e.message}');
      print('STATUS CODE: ${e.response?.statusCode}');
      print('RESPONSE DATA: ${e.response?.data}');
      print('=======================================');

      throw Exception(_handleDioError(e));
    } catch (e) {
      print('========== REGISTER GENERAL ERROR ==========');
      print(e);
      print('============================================');

      final message = e.toString().replaceFirst('Exception: ', '');
      throw Exception(message);
    }
  }

  String _handleDioError(DioException e) {
    if (e.response != null && e.response?.data != null) {
      final responseData = e.response!.data;

      if (responseData is Map<String, dynamic>) {
        final message = responseData['message'];
        if (message != null && message.toString().trim().isNotEmpty) {
          return message.toString();
        }
      }
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'انتهت مهلة الاتصال بالخادم';
      case DioExceptionType.sendTimeout:
        return 'انتهت مهلة إرسال الطلب';
      case DioExceptionType.receiveTimeout:
        return 'انتهت مهلة استلام البيانات من الخادم';
      case DioExceptionType.connectionError:
        return 'تعذر الاتصال بالخادم، تأكد من الإنترنت';
      case DioExceptionType.badCertificate:
        return 'مشكلة في شهادة الأمان';
      case DioExceptionType.cancel:
        return 'تم إلغاء الطلب';
      case DioExceptionType.badResponse:
        return 'حدث خطأ من الخادم';
      case DioExceptionType.unknown:
        return 'حدث خطأ غير متوقع، حاول مرة أخرى';
    }
  }
}