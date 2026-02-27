import 'package:flutter_bloc/flutter_bloc.dart';
import 'register_event.dart';
import 'register_state.dart';

import '../../repositories/register_repository.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterRepository repository;

  RegisterBloc(this.repository) : super(RegisterInitial()) {
    on<RegisterSubmitted>((event, emit) async {
      emit(RegisterLoading());

      final result = await repository.register(event.request);

      result.fold(
        (error) => emit(RegisterFailure(error)),
        (data) => emit(RegisterSuccess(data.message)),
      );
    });
  }
}
