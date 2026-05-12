part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}
final class GetCatoriesSuccessState extends HomeState {
 final  List<Category> catories ; 
 GetCatoriesSuccessState({required this.catories});
}
final class GetCatoriesErrorState extends HomeState {}
final class GetCatoriesLoadingState extends HomeState {}
