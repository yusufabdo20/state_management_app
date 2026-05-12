import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:state_management_app/core/services/categories_services.dart';
import 'package:state_management_app/features/home/data/models/get_categories_response_model/get_categories_response_model.dart';

import '../models/get_categories_response_model/datum.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  CategoriesServices categoriesServices = CategoriesServices();
  getAllCategories() async {
    try {
      emit(GetCatoriesLoadingState());
      GetCategoriesResponseModel getCategoriesResponseModel =
          await categoriesServices.getAllCategries();
          emit(GetCatoriesSuccessState(catories: getCategoriesResponseModel.data??[])) ; 
    } catch (e) {
      emit(GetCatoriesErrorState()); 
    }
  }
}
