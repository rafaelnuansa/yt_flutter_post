import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions
    (
      baseUrl : 'http://192.168.1.17:8000/api',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
      headers: {
        'Content-Type' : 'application/json',
        'Accept' : 'application/json',
      }
     )
  );
}