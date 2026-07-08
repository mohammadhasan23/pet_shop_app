import 'package:flutter/material.dart';
import 'core/app/app.dart';
import 'core/storage/token_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await TokenStorage.clearToken(); // مؤقتاً فقط للتست

  runApp(const App());
}