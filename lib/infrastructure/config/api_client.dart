import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

late Dio dio;

void initDio() {
  final baseUrl = dotenv.env['API_URL'];
  if (baseUrl == null || baseUrl.isEmpty) {
    throw Exception('API_URL no está definido en .env');
  }

  dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 2),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );
}
