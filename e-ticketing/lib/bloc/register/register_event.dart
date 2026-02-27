import '../../models/request/register_request_model.dart';

abstract class RegisterEvent {}

// Event saat pengguna menekan tombol register
class RegisterSubmitted extends RegisterEvent {
  final RegisterRequestModel request;

  RegisterSubmitted(this.request);
}
