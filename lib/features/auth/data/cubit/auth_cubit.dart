import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:state_management_app/core/cache/cache_heloper.dart';
import 'package:state_management_app/core/services/auth_services.dart';
import 'package:state_management_app/features/auth/data/models/register_user_model/register_user_model.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  AuthServices authServices = AuthServices();
  registerUser({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String rePassword,
  }) async {
    try {
      emit(RegisterLoadingState());
      RegisterUserResponseModel? regiseredUser = await authServices
          .registerUser(
            name: name,
            email: email,
            phone: phone,
            password: password,
            rePassword: rePassword,
          );
      emit(RegisterSuccessState());
    } catch (e) {
      emit(RegisterErrorState());
    }
  }

  login({required String email, required String password}) async {
    try {
      emit(LoginLoadingState());
      RegisterUserResponseModel? loginUser = await authServices.login(
        email: email,
        password: password,
      ); 
      emit(LoginSuccessState(responseModel: loginUser!));
    } catch (e) {
      emit(LoginErrorState());
    }
  }
  IconData suffixIcon = Icons.visibility;
  bool isPassword = true ;
  changePasswordIcon(){
    isPassword = !isPassword ; 
    suffixIcon = isPassword ?  Icons.visibility_off : Icons.visibility ; 
    emit(ChangePasswordIconState());
  } 
}
