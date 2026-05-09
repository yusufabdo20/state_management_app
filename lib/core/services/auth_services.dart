import 'package:dio/dio.dart';
import 'package:state_management_app/core/constants/app_constants.dart';
import 'package:state_management_app/features/auth/data/models/register_user_model/register_user_model.dart';

class AuthServices {
  Dio dio = Dio();
  //https://ecommerce.routemisr.com/api/v1/auth/signup
  //https://ecommerce.routemisr.com/api/v1/auth/signin
  //https://ecommerce.routemisr.com/api/v1/products

  Future<RegisterUserResponseModel?> registerUser({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String rePassword,
  }) async {
    try {
      Response res = await dio.post(
        AppConstants.signupEndpoint,
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
          "rePassword": rePassword,
        },
      );
      Map<String, dynamic> jsonData = res.data;
      RegisterUserResponseModel registerUserResponseModel =
          RegisterUserResponseModel.fromJson(jsonData);
      return registerUserResponseModel;
    } on DioException catch (e) {
      throw e;
    } catch (e) {
      print(e);
    }
  }

  Future<RegisterUserResponseModel?> login({
    required String email,
    required String password,
  }) async {
    try {
      Response res = await dio.post(
        AppConstants.signinEndpoint,
        data: {"email": email, "password": password},
      );
      Map<String, dynamic> jsonData = res.data;
      RegisterUserResponseModel registerUserResponseModel =
          RegisterUserResponseModel.fromJson(jsonData);
      return registerUserResponseModel;
    } on DioException catch (e) {
      throw e;
    } catch (e) {
      print(e);
    }
  }
}
