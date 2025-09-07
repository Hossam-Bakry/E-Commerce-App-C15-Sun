import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/failures/failure.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_in_request.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repo.dart';

class SignInUseCase {
  final AuthRepo _authRepo;

  SignInUseCase(this._authRepo);

  Future<Either<Failure, bool>> call(SignInRequest data) async {
    return await _authRepo.signIn(data);
  }
}
