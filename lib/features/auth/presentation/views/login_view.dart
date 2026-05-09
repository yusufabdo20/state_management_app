import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../home/views/home_view.dart';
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Login View'),
              SizedBox(height: 16),
            
              CustomTextFormField(
                labelText: 'Email',
                controller: emailController,
                keybaordType: TextInputType.emailAddress,
              ),
             
              CustomTextFormField(
                labelText: 'Password',
                controller: passwordController,
                isPassword: true,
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
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeView())); 
                  }
                  if (state is LoginErrorState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Error Login"),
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
                
                  child:  ElevatedButton(
                    onPressed: () {
                      context.read<AuthCubit>().login(
                        email: emailController.text,
                        password: passwordController.text,
                      );
                    },
                    child:  Text("Login"),
                  )
                
              ),
            ],
          ),
        ),
      ),
    );
  }
}
