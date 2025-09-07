import 'dart:convert';

import 'failure.dart';

/// General remote failures
class ServerFailure extends Failure {
  String? error, errorCode;
  String? message;

  ServerFailure({
    required super.statusCode,
    super.messageAr,
    super.messageEn,
    this.error,
    this.errorCode,
    this.message,
  });

  factory ServerFailure.fromMap(Map<String, dynamic> map) {
    return ServerFailure(
      statusCode: map['statusCode'] ?? '',
      error: map['error'],
      messageAr: map['messageAr'],
      messageEn: map['messageEn'],
      errorCode: map['errorCode'] ?? '',
    );
  }

  factory ServerFailure.fromJson(String source) =>
      ServerFailure.fromMap(json.decode(source));
}
