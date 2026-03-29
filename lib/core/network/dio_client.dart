import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://generativelanguage.googleapis.com',
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {
          'Content-Type': 'application/json',
          'x-goog-api-key': dotenv.env['GEMINI_API_KEY'] ?? '',
        },
      ),
    );

    dio.interceptors.add(PrettyDioLogger());
    return dio;
  }
}
