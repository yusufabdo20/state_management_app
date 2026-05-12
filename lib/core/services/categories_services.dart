import 'package:dio/dio.dart';
import 'package:state_management_app/core/constants/app_constants.dart';
import 'package:state_management_app/features/home/data/models/get_categories_response_model/get_categories_response_model.dart';

class CategoriesServices {
  Dio dio = Dio();
 
 Future<GetCategoriesResponseModel> getAllCategries () async { 
   Response response =  await  dio.get(AppConstants.categoriesEndpoint, ); 
   return GetCategoriesResponseModel.fromJson(response.data); 
  }
 
  } 