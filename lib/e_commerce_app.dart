import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management_app/core/services/auth_services.dart';
import 'package:state_management_app/features/auth/data/cubit/auth_cubit.dart';
import 'package:state_management_app/features/auth/data/repo/auth_repo.dart';
import 'package:state_management_app/features/auth/presentation/views/login_view.dart';
import 'package:state_management_app/features/splash_screen%20/splash_screen.dart';

import 'features/auth/presentation/views/register_view.dart' show RegisterView;

class ECommerceApp extends StatelessWidget {
  const ECommerceApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context)=>AuthCubit(authRepo: AuthRepoImp(authServices: AuthServices())))
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: SplashScreen(),
      ),
    );
  }
}
