import 'package:dartz/dartz.dart';
import '../models/request/register_request_model.dart';
import '../models/response/register_response_model.dart';
import '../services/api_service.dart';

class RegisterRepository {
  final ApiService _apiService = ApiService();

  Future<Either<String, RegisterResponseModel>> register(
    RegisterRequestModel request,
  ) async {
    try {
      final result = await _apiService.register(request);
      return Right(result);
    } catch (e) {
      return const Left("Pendaftaran Gagal. Silakan coba lagi.");
    }
  }
}
