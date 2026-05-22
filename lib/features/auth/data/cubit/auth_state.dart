part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class RegisterSuccessState extends AuthState {}

final class RegisterErrorState extends AuthState {}

final class RegisterLoadingState extends AuthState {}

final class LoginSuccessState extends AuthState {
  final  RegisterUserResponseModel responseModel;
    LoginSuccessState({required this.responseModel});
}
final class LoginErrorState extends AuthState {
 final String errorMsg ;

  LoginErrorState({required this.errorMsg});

}

final class LoginLoadingState extends AuthState {}
final class ChangePasswordIconState extends AuthState {}