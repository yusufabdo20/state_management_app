import 'package:flutter/material.dart';
import 'package:state_management_app/core/cache/cache_heloper.dart';
import 'package:state_management_app/e_commerce_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  runApp(const ECommerceApp());
}
