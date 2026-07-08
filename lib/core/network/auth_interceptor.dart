import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('jwt_token'); // نفس الاسم المستخدم عندك بحفظ التوكن

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    // إضافة الـ Headers الافتراضية للـ Content-Type
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';

    return super.onRequest(options, handler);
  }
}