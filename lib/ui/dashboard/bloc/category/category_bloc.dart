import 'package:ecommerce_app/data/api/api_client.dart';
import 'package:ecommerce_app/data/model/category.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/category/category_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/constants/api_constants.dart';
import 'category_event.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  APIClient apiClient;

  CategoryBloc({required this.apiClient}) : super(CatgoryInitialState()) {
    on<GetCatogoriesEvent>((event, emit) async {
      emit(CatgoryLoadingState());
      try {
        dynamic result = await apiClient.getAPI(
          url: APIConstants.categoriesEndPoint,
        );
        if (result["status"]) {
          emit(
            CatgorySuccessState(
              categories: result["data"]
                  .map<Category>((e) => Category.fromJson(e))
                  .toList(),
            ),
          );
        } else {
          emit(CatgoryErrorState(errorMessage: result["message"]));
        }
      } catch (e) {
        emit(CatgoryErrorState(errorMessage: e.toString()));
      }
    });
  }
}
