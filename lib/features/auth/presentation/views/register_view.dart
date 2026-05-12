import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management_app/features/auth/data/cubit/auth_cubit.dart';
import 'package:state_management_app/features/auth/presentation/views/login_view.dart';

import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../home/presentation/views/home_view.dart';

class RegisterView extends StatelessWidget {
  RegisterView({super.key});
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController rePasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Register View')),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: RegisterForm(
              nameController: nameController,
              emailController: emailController,
              phoneController: phoneController,
              passwordController: passwordController,
              rePasswordController: rePasswordController,
            ),
          ),
        ),
      ),
    );
  }
}

class RegisterForm extends StatelessWidget {
  RegisterForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.passwordController,
    required this.rePasswordController,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController rePasswordController;
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Register View'),
          SizedBox(height: 16),
          CustomTextFormField(
            labelText: 'Name',
            controller: nameController,
            validation: (value) {
              if (value == null || value.isEmpty) {
                return "Please Enter your Name ";
              }
              return null;
            },
          ),
          CustomTextFormField(
            labelText: 'Email',
            controller: emailController,
            keybaordType: TextInputType.emailAddress,
            validation: (value) {
              if (value == null || value.isEmpty) {
                return "Please Enter your Email ";
              }
              return null;
            },
          ),
          CustomTextFormField(
            labelText: 'Phone',
            controller: phoneController,
            keybaordType: TextInputType.phone,
            validation: (value) {
              if (value == null || value.isEmpty) {
                return "Please Enter your Phone ";
              }
              return null;
            },
          ),
          CustomTextFormField(
            labelText: 'Password',
            controller: passwordController,
            isPassword: true,
            validation: (value) {
              if (value == null || value.isEmpty) {
                return "Please Enter your Password ";
              } else if (value.length < 8) {
                return "Please Put 8 chars";
              }
              return null;
            },
          ),
          CustomTextFormField(
            labelText: 'Re-Password',
            controller: rePasswordController,
            isPassword: true,
            validation: (value) {
              if (value == null || value.isEmpty) {
                return "Please Enter your Re-Password ";
              } else if (value.length < 8) {
                return "Please Put 8 chars";
              } else if (value != passwordController.text) {
                return "Passwords not matches ";
              }
              return null;
            },
          ),
          BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is RegisterSuccessState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Success Register"),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 7),
                  ),
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeView()),
                );
              }
              if (state is RegisterErrorState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Error Register"),
                    backgroundColor: Colors.red,
                    duration: Duration(seconds: 6),
                  ),
                );
              }
              if (state is RegisterLoadingState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Loading ... "),
                    backgroundColor: Colors.deepOrange,
                    duration: Duration(seconds: 3),
                  ),
                );
              }
            },
            builder: (context, state) {
              return ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    print(nameController.text);
                    print(emailController.text);
                    print(phoneController.text);
                    print(passwordController.text);
                    print("OK");
                    context.read<AuthCubit>().registerUser(
                      name: nameController.text,
                      email: emailController.text,
                      phone: phoneController.text,
                      password: passwordController.text,
                      rePassword: rePasswordController.text,
                    );
                  }
                  // context.read<AuthCubit>().registerUser(
                  //   name: nameController.text,
                  //   email: emailController.text,
                  //   phone: phoneController.text,
                  //   password: passwordController.text,
                  //   rePassword: rePasswordController.text,
                  // );
                },
                child: state is RegisterLoadingState
                    ? CircularProgressIndicator()
                    : Text("Register"),
              );
            },
          ),

          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LoginView()),
              );
            },
            child: Text("LOGIN"),
          ),
        ],
      ),
    );
  }
}
