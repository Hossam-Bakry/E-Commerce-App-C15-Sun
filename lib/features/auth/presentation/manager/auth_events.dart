part of 'auth_bloc.dart';

sealed class AuthEvents {}

class SignInEvent extends AuthEvents {
  final SignInRequest data;

  SignInEvent(this.data);

}
