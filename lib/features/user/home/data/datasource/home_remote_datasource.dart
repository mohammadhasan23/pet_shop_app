import 'package:dio/dio.dart';

import '../models/category_model.dart';

class HomeRemoteDataSource {
  final Dio dio;

  HomeRemoteDataSource(this.dio);

  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await dio.get(
        'Categories/all',
      );

      print('========== CATEGORIES RESPONSE ==========');
      print('STATUS CODE: ${response.statusCode}');
      print('DATA: ${response.data}');
      print('========================================');

      final data = response.data;

      if (data is List) {
        return data
            .map((e) => CategoryModel.fromJson(e))
            .toList();
      }

      throw Exception('صيغة البيانات غير صحيحة');
    } on DioException catch (e) {
      print('========== CATEGORY ERROR ==========');
      print(e.response?.data);
      print('===================================');

      throw Exception(_handleDioError(e));
    } catch (e) {
      throw Exception(
        e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'انتهت مهلة الاتصال';
      case DioExceptionType.sendTimeout:
        return 'انتهت مهلة الإرسال';
      case DioExceptionType.receiveTimeout:
        return 'انتهت مهلة الاستقبال';
      case DioExceptionType.connectionError:
        return 'لا يوجد اتصال بالخادم';
      case DioExceptionType.badResponse:
        return 'حدث خطأ من السيرفر';
      default:
        return 'حدث خطأ غير متوقع';
    }
  }
}