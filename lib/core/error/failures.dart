import "package:equatable/equatable.dart";

abstract class Failures extends Equatable {
  final String message;
  const Failures(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failures{
  const ServerFailure([ super.message = "Server error occurred"]);
}

class ConnectionFailure extends Failures{
  const ConnectionFailure([super.message = 'No Internet Connection']);
}