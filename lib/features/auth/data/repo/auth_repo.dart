import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:state_management_app/core/errors/error_handling.dart';
import 'package:state_management_app/core/errors/failures.dart';
import 'package:state_management_app/core/services/auth_services.dart';
import 'package:state_management_app/features/auth/data/models/login_user_response_model/login_user_response_model.dart';

import '../models/register_user_model/register_user_model.dart';

abstract class AuthRepo {
//  Future<LoginUserResponseModel> login(String email , String pass) ;
 Future<Either<Failure , RegisterUserResponseModel>> login(String email , String pass) ;
}


class AuthRepoImp implements AuthRepo {

  final AuthServices authServices ; 
  AuthRepoImp({required this.authServices});
  
  @override
  Future<Either<Failure, RegisterUserResponseModel>> login(String email, String pass)async{
    try{
      final user= await authServices.login(email: email, password: pass) ; 
      return Right(user) ;
    }on DioException catch(e){
        return Left(ErrorHandling.handleDioError(e)); 
    } catch(e){
        return Left(UnExpectedFailure()) ;
    }
  }

  
}