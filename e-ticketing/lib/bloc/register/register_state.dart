abstract class RegisterState {}

// Kondisi awal (form kosong)
class RegisterInitial extends RegisterState {}

// Kondisi saat loading (muncul spinner)
class RegisterLoading extends RegisterState {}

// Kondisi saat registrasi berhasil
class RegisterSuccess extends RegisterState {
  final String
  message; // Anda dapat menggantinya dengan RegisterResponseModel jika sudah dibuat

  RegisterSuccess(this.message);
}

// Kondisi saat registrasi gagal (muncul pesan error)
class RegisterFailure extends RegisterState {
  final String message;

  RegisterFailure(this.message);
}
