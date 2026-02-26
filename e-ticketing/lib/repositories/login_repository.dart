import 'package:dartz/dartz.dart';
import '../models/request/login_request_model.dart';
import '../models/response/login_response_model.dart';
import '../services/api_service.dart';

class LoginRepository {
  final ApiService _apiService = ApiService();

  // Left: String (Pesan Error), Right: Model (Data Sukses)
  Future<Either<String, LoginResponseModel>> login(
    LoginRequestModel request,
  ) async {
    try {
      final result = await _apiService.login(request);
      return Right(result);
    } catch (e) {
      return const Left("Login Gagal. Periksa username dan password Anda.");
    }
  }
}
