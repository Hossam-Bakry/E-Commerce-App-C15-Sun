import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/network/end_points.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_in_request.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';

abstract class AuthInterfaceDataSource {
  Future<Response> signIn(SignInRequest data);

  Future<Response> signUp(SignUpRequest data);
}

class RemoteAuthDataSource implements AuthInterfaceDataSource {

  final Dio _dio;
  RemoteAuthDataSource(this._dio);

  @override
  Future<Response> signIn(SignInRequest data) async {
    return await _dio.post(
      EndPoints.signIn,
      data: data.toJson(),
    );
  }

  @override
  Future<Response> signUp(SignUpRequest data) async {
    return await _dio.post(
      EndPoints.signUp,
      data: data.toJson(),
    );
  }
}
