abstract class Failure {
  final String message;
  Failure({required this.message});
}

class ServerFailure extends Failure {
  final int? statusCode ;

  ServerFailure({required super.message ,  this.statusCode, }); 

}
class NetworkFailure extends Failure {
  NetworkFailure(): super(message: "Check your Internet Connection") ; 
}


class UnauthorizedFailure extends Failure {//401
  UnauthorizedFailure(): super(message: "Token , Session End , Try to Login again") ; 
}

class NotFoundFailure extends Failure {
  NotFoundFailure(): super(message: "Not Found") ; 
}
class UnExpectedFailure extends Failure {
  UnExpectedFailure(): super(message: "UnExpectedFailure") ; 
}
