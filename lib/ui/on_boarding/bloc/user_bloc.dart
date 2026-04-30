import 'package:ecommerce_app/data/api/api_client.dart';
import 'package:ecommerce_app/ui/on_boarding/bloc/user_event.dart';
import 'package:ecommerce_app/ui/on_boarding/bloc/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../domain/constants/api_constants.dart';
import '../../../domain/constants/app_constants.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final APIClient apiClient;

  UserBloc({required this.apiClient}) : super(UserInitialState()) {
    on<UserSignUpEvent>((event, emit) async {
      emit(UserLoadingState());
      try {
        dynamic result = await apiClient.postAPI(
          url: APIConstants.signUpEndPoint,
          reqBody: {
            "name": event.name,
            "mobile_number": event.mobile,
            "email": event.email,
            "password": event.password,
          },
        );

        if (result["status"]) {
          emit(UserSuccessState());
        } else {
          emit(UserFailureState(errorMessage: result["message"]));
        }
      } catch (e) {
        emit(UserFailureState(errorMessage: e.toString()));
      }
    });
    on<UserLoginEvent>((event, emit) async {
      emit(UserLoadingState());
      try {
        dynamic result = await apiClient.postAPI(
          url: APIConstants.loginEndPoint,
          reqBody: {"email": event.email, "password": event.password},
        );

        if (result["status"]) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.setString(AppConstants.keyToken, result["tokan"]);
          emit(UserSuccessState());
        } else {
          emit(UserFailureState(errorMessage: result["message"]));
        }
      } catch (e) {
        emit(UserFailureState(errorMessage: e.toString()));
      }
    });
  }
}
