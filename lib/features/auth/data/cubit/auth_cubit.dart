import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:state_management_app/core/cache/cache_heloper.dart';
import 'package:state_management_app/core/services/auth_services.dart';
import 'package:state_management_app/features/auth/data/models/register_user_model/register_user_model.dart';
import 'package:state_management_app/features/auth/data/repo/auth_repo.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.authRepo}) : super(AuthInitial());
  AuthRepo authRepo;

  login({required String email, required String password}) async {
    final result = await authRepo.login(email, password);
    result.fold(
      (error) {
        emit(LoginErrorState(errorMsg: error.message));
      },
      (data) {
        emit(LoginSuccessState(responseModel: data));
      },
    );
  }
  // registerUser({
  //   required String name,
  //   required String email,
  //   required String phone,
  //   required String password,
  //   required String rePassword,
  // }) async {
  //   try {
  //     emit(RegisterLoadingState());
  //     RegisterUserResponseModel? regiseredUser = await authServices
  //         .registerUser(
  //           name: name,
  //           email: email,
  //           phone: phone,
  //           password: password,
  //           rePassword: rePassword,
  //         );
  //     emit(RegisterSuccessState());
  //   } catch (e) {
  //     emit(RegisterErrorState());
  //   }
  // }

  IconData suffixIcon = Icons.visibility;
  bool isPassword = true;
  changePasswordIcon() {
    isPassword = !isPassword;
    suffixIcon = isPassword ? Icons.visibility_off : Icons.visibility;
    emit(ChangePasswordIconState());
  }
}
