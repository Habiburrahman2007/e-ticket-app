import 'package:dio/dio.dart';
import '../models/request/login_request_model.dart';
import '../models/response/login_response_model.dart';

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
}
