import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/core/failures/failures.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_in_request.dart';
import 'package:ecommerce_app/features/auth/domain/use_cases/sign_in_use_case.dart';

part 'auth_events.dart';

part 'auth_states.dart';

class AuthBloc extends Bloc<AuthEvents, AuthStates> {
  AuthBloc() : super(AuthInitial()) {
    on<SignInEvent>((_signIn));
  }

  late SignInUseCase signInUseCase;

  FutureOr<void> _signIn(SignInEvent event, Emitter<AuthStates> emit) async {
    /// calling login use case

    emit(AuthLoading());
    final result = await signInUseCase(event.data);

    return result.fold(
      (fail) {
        var serverError = fail as ServerFailure;
        emit(AuthError(
            errorMessage: serverError.message ?? "Something went wrong"));
      },
      (data) {
        emit(AuthSuccess());
      },
    );
  }
}
