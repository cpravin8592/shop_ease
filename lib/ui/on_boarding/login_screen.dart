import 'package:ecommerce_app/ui/on_boarding/bloc/user_bloc.dart';
import 'package:ecommerce_app/ui/on_boarding/bloc/user_event.dart';
import 'package:ecommerce_app/ui/on_boarding/bloc/user_state.dart';
import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_button.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_text.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../domain/constants/app_constants.dart';
import '../../domain/constants/app_routes.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController _tecEmail = TextEditingController();
  final TextEditingController _tecPassword = TextEditingController();
  bool isPwdVisible = false;
  bool isListen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              const SizedBox(height: 48),
              Image.asset("assets/images/logo.png", height: 240),
              const SizedBox(height: 48),
              CustomTextField(
                hintText: "Enter your email",
                controller: _tecEmail,
                prefixIcon: HugeIcon(icon: HugeIcons.strokeRoundedMail01),
              ),
              const SizedBox(height: 24),
              StatefulBuilder(
                builder: (context, ss) {
                  return CustomTextField(
                    obscureText: !isPwdVisible,
                    hintText: "Enter your password",
                    controller: _tecPassword,
                    prefixIcon: HugeIcon(
                      icon: HugeIcons.strokeRoundedLockPassword,
                    ),
                    suffixIcon: InkWell(
                      onTap: () {
                        isPwdVisible = !isPwdVisible;
                        ss(() {});
                      },
                      child: HugeIcon(
                        icon: isPwdVisible
                            ? HugeIcons.strokeRoundedView
                            : HugeIcons.strokeRoundedViewOffSlash,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
              BlocConsumer<UserBloc, UserState>(
                listenWhen: (_, _) => isListen,
                buildWhen: (_, _) => isListen,
                builder: (context, state) {
                  return CustomButton(
                    child: state is UserLoadingState
                        ? Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : CustomText(
                            text: "Login",
                            fontSize: 20,
                            fontWeight: .w600,
                            color: Colors.white,
                          ),
                    onPressed: () {
                      isListen = true;
                      context.read<UserBloc>().add(
                        UserLoginEvent(
                          email: _tecEmail.text,
                          password: _tecPassword.text,
                        ),
                      );
                    },
                  );
                },
                listener: (context, state) {
                  if (state is UserSuccessState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: CustomText(
                          text: "User logged in successfully.!",
                          color: Colors.white,
                        ),
                      ),
                    );
                    Navigator.pushReplacementNamed(
                      context,
                      AppRoutes.dashboard,
                    );
                  } else if (state is UserFailureState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: CustomText(
                          text: state.errorMessage,
                          color: Colors.white,
                        ),
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: () {
                  isListen = false;
                  Navigator.pushNamed(context, AppRoutes.register);
                },
                child: RichText(
                  textAlign: .center,
                  text: TextSpan(
                    text: "Don't have an account?",
                    style: TextStyle(
                      fontFamily: AppConstants.poppins,
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                    children: [
                      WidgetSpan(child: const SizedBox(width: 4)),
                      TextSpan(
                        text: "Sign Up",
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
