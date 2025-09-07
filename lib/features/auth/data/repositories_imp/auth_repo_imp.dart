import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/enums/response_status.dart';
import 'package:ecommerce_app/core/failures/failure.dart';
import 'package:ecommerce_app/core/failures/failures.dart';
import 'package:ecommerce_app/features/auth/data/data_sources/auth_data_source.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_in_request.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repo.dart';

class AuthRepoImp implements AuthRepo {
  final AuthInterfaceDataSource _authInterfaceDataSource;

  AuthRepoImp(this._authInterfaceDataSource);

  @override
  Future<Either<Failure, bool>> signIn(SignInRequest data) async {
    try {
      final response = await _authInterfaceDataSource.signIn(data);

      if (response.statusCode == 200 &&
          response.data["message"] == ResponseStatus.success) {
        /// TODO: Save token on shared preferences
        return const Right(true);
      } else {
        return Left(ServerFailure(
          statusCode: response.statusCode.toString(),
          message: response.data["message"],
        ));
      }
    } on DioException catch (dioException) {
      return Left(ServerFailure(
        statusCode: dioException.response?.statusCode.toString() ?? "",
        message: dioException.response?.data["message"] ?? "",
      ));
    }
  }

  @override
  Future<Either<Failure, bool>> signUp(SignUpRequest data) async {
    try {
      final response = await _authInterfaceDataSource.signUp(data);

      if (response.statusCode == 201 &&
          response.data["message"] == ResponseStatus.success) {
        return const Right(true);
      } else {
        return Left(ServerFailure(
          statusCode: response.statusCode.toString(),
          message: response.data["message"],
        ));
      }
    } on DioException catch (dioException) {
      return Left(ServerFailure(
        statusCode: dioException.response?.statusCode.toString() ?? "",
        message: dioException.response?.data["message"] ?? "",
      ));
    }
  }
}
