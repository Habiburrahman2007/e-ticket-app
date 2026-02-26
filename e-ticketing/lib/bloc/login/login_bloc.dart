import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/login_repository.dart';
import '../../utils/session_manager.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository repository;
  final SessionManager sessionManager = SessionManager();

  LoginBloc(this.repository) : super(LoginInitial()) {
    // 1. Logika saat LoginSubmitted diterima
    on<LoginSubmitted>((event, emit) async {
      emit(LoginLoading()); // UI jadi loading

      final result = await repository.login(event.request);

      result.fold(
        (error) => emit(LoginFailure(error)), // UI tampilkan error
        (data) async {
          await sessionManager.saveSession(data.accessToken);
          emit(LoginSuccess(data)); // UI pindah halaman
        },
      );
    });

    // 2. Logika saat LogoutPressed diterima
    on<LogoutPressed>((event, emit) async {
      await sessionManager.removeSession();
      emit(LogoutSuccess()); // UI balik ke halaman login
    });
  }
}
