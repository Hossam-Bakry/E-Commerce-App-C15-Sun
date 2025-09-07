import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/failures/failure.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repo.dart';

class SignUpUseCase {
  final AuthRepo _authRepo;

  SignUpUseCase(this._authRepo);

  Future<Either<Failure, bool>> call(SignUpRequest data) async {
    return await _authRepo.signUp(data);
  }
}
