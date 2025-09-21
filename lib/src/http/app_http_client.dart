import 'package:dio/dio.dart';

class AppHttpClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://viacep.com.br/ws/',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
      contentType: 'application/json; charset=utf-8',
    ),
  );
}
