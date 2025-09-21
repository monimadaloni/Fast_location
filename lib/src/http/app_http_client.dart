import 'package:dio/dio.dart';

class AppHttpClient {
  static Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://viacep.com.br/ws/',
      connectTimeout: 5000,
      receiveTimeout: 3000,
    ),
  );
}
