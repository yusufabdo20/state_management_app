import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management_app/features/auth/data/cubit/auth_cubit.dart';
import 'package:state_management_app/features/auth/presentation/views/login_view.dart';

import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../home/views/home_view.dart';

class RegisterView extends StatelessWidget {
  RegisterView({super.key});
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController rePasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register View')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Register View'),
                SizedBox(height: 16),
                CustomTextFormField(
                  labelText: 'Name',
                  controller: nameController,
                ),
                CustomTextFormField(
                  labelText: 'Email',
                  controller: emailController,
                  keybaordType: TextInputType.emailAddress,
                ),
                CustomTextFormField(
                  labelText: 'Phone',
                  controller: phoneController,
                  keybaordType: TextInputType.phone,
                ),
                CustomTextFormField(
                  labelText: 'Password',
                  controller: passwordController,
                  isPassword: true,
                ),
                CustomTextFormField(
                  labelText: 'Re-Password',
                  controller: rePasswordController,
                  isPassword: true,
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
                        context.read<AuthCubit>().registerUser(
                          name: nameController.text,
                          email: emailController.text,
                          phone: phoneController.text,
                          password: passwordController.text,
                          rePassword: rePasswordController.text,
                        );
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
          ),
        ),
      ),
    );
  }
}
