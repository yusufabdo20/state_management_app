import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management_app/core/constants/app_constants.dart';
import 'package:state_management_app/features/auth/presentation/views/register_view.dart';

import '../../../../core/cache/cache_heloper.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../home/presentation/views/home_view.dart';
import '../../data/cubit/auth_cubit.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login View')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: LoginForm(
            emailController: emailController,
            passwordController: passwordController,
          ),
        ),
      ),
    );
  }
}

class LoginForm extends StatelessWidget {
  LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Login View'),
          SizedBox(height: 16),

          CustomTextFormField(
            labelText: 'Email',
            controller: emailController,
            keybaordType: TextInputType.emailAddress,
            validation: (value) {
              if (value == null || value.isEmpty) {
                return "please Enter your Email";
              }
              return null;
            },
          ),

          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              return CustomTextFormField(
                labelText: 'Password',
                controller: passwordController,
                isPassword: context.read<AuthCubit>().isPassword,
                suffixIcon: context.read<AuthCubit>().suffixIcon,
                onPressedSuffix: () => context.read<AuthCubit>().changePasswordIcon(),
                validation: (value) {
                  if (value == null || value.isEmpty) {
                    return "please Enter your Password";
                  }
                  if (value.length < 6) {
                    return "Password must be at least 6 characters";
                  }
                  if (state is ChangePasswordIconState){
                    if (context.read<AuthCubit>().isPassword==false) {
                      return "Password is not hidden" ; 
                    }
                  }
                  return null;
                },
              );
            },
          ),

          BlocListener<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is LoginSuccessState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Login Successful"),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 7),
                  ),
                );
                AppConstants.token = state.responseModel.token ?? "";
                CacheHelper.saveData(key: "token", value: AppConstants.token);
                emailController.clear();
                passwordController.clear();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeView()),
                );
              }
              if (state is LoginErrorState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.errorMsg),
                    backgroundColor: Colors.red,
                    duration: Duration(seconds: 6),
                  ),
                );
              }
              if (state is LoginLoadingState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Loading ... "),
                    backgroundColor: Colors.deepOrange,
                    duration: Duration(seconds: 3),
                  ),
                );
              }
            },

            child: ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  context.read<AuthCubit>().login(
                    email: emailController.text,
                    password: passwordController.text,
                  );
                }
              },
              child: Text("Login"),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RegisterView()),
              );
            },
            child: Text("Register"),
          ),
        ],
      ),
    );
  }
}
