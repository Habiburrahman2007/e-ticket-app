import 'package:dio/dio.dart';
import '../models/request/login_request_model.dart';
import '../models/response/login_response_model.dart';
import '../models/request/register_request_model.dart';
import '../models/response/register_response_model.dart';

class ApiService {
  final Dio _dio = Dio();
  final String baseUrl = 'https://dummyjson.com';

  Future<LoginResponseModel> login(LoginRequestModel requestBody) async {
    try {
      final response = await _dio.post(
        '$baseUrl/auth/login',
        data: requestBody.toJson(),
      );
      return LoginResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow; // Melempar error ke layer berikutnya
    }
  }

  Future<RegisterResponseModel> register(
    RegisterRequestModel requestBody,
  ) async {
    try {
      final response = await _dio.post(
        '$baseUrl/users/add', // Endpoint dummyjson untuk nambah user baru
        data: requestBody.toJson(),
      );
      return RegisterResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow; // Melempar error ke layer berikutnya
    }
  }
}
