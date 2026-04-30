import 'package:ecommerce_app/data/model/category.dart';

abstract class CategoryState {}

class CatgoryInitialState extends CategoryState {}

class CatgoryLoadingState extends CategoryState {}

class CatgorySuccessState extends CategoryState {
  List<Category> categories;

  CatgorySuccessState({required this.categories});
}

class CatgoryErrorState extends CategoryState {
  final String errorMessage;

  CatgoryErrorState({required this.errorMessage});
}
