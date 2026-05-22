import 'package:flutter/material.dart';
import 'package:state_management_app/core/cache/cache_heloper.dart';
import 'package:state_management_app/core/constants/app_constants.dart';
import 'package:state_management_app/features/auth/presentation/views/login_view.dart';
import 'package:state_management_app/features/home/presentation/views/home_view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool isLoged = false;

  checkLogin() async {
    Future.delayed(Duration(seconds: 5), () {
      AppConstants.token = CacheHelper.getData("token");
      isLoged = AppConstants.token?.isNotEmpty ?? false;
      print(AppConstants.token);

      if (isLoged == true) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeView()));
      } else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginView()));
      }
    });
  }

  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Image.asset("assets/images/download.jpeg")),
    );
  }
}
