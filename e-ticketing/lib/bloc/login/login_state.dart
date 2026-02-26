import '../../models/response/login_response_model.dart';

abstract class LoginState {}

// Kondisi awal (form kosong)
class LoginInitial extends LoginState {}

// Kondisi saat loading (muncul spinner)
class LoginLoading extends LoginState {}

// Kondisi saat login berhasil
class LoginSuccess extends LoginState {
  final LoginResponseModel response;

  LoginSuccess(this.response);
}

// Kondisi saat login gagal (muncul pesan error)
class LoginFailure extends LoginState {
  final String message;

  LoginFailure(this.message);
}

// Kondisi setelah berhasil logout
class LogoutSuccess extends LoginState {}
