import 'package:dio/dio.dart';

class ApiService {
  final String baseUrl = 'https://sonic-zdi0.onrender.com/api/';
  final Dio dio;

  ApiService({required this.dio});
  Future<Map<String, dynamic>> get(String endPoint) async {
    final response = await dio.get('$baseUrl$endPoint');
    return response.data;
  }
}
