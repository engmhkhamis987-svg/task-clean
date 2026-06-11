import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final int statusCode;
  final String message;

  const Failure(this.statusCode, this.message);

  String get errorMessage => 'Error $statusCode: $message';

  @override
  List<Object?> get props => [statusCode, message];
}

class ServerFailure extends Failure {
  const ServerFailure(super.statusCode, super.message);
}
