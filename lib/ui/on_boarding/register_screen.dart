import 'package:ecommerce_app/ui/on_boarding/bloc/user_bloc.dart';
import 'package:ecommerce_app/ui/on_boarding/bloc/user_event.dart';
import 'package:ecommerce_app/ui/on_boarding/bloc/user_state.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_text.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/round_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../domain/constants/app_constants.dart';
import '../../domain/utils/app_colors.dart';
import '../../domain/utils/custom_widgets/custom_button.dart';
import '../../domain/utils/custom_widgets/custom_textfield.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final TextEditingController _tecName = TextEditingController();
  final TextEditingController _tecEmail = TextEditingController();
  final TextEditingController _tecMobile = TextEditingController();
  final TextEditingController _tecPassword = TextEditingController();
  final TextEditingController _tecCnfPassword = TextEditingController();
  bool isPwdVisible = false, isCnfPwdVisible = false;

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
              Row(
                spacing: 8,
                children: [
                  RoundIconButton(
                    icon: HugeIcon(icon: HugeIcons.strokeRoundedArrowLeft01),
                    onPressed: () => Navigator.pop(context),
                  ),
                  CustomText(
                    text: "Create an account",
                    fontSize: 18,
                    fontWeight: .w600,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Image.asset("assets/images/logo.png", height: 160),
              const SizedBox(height: 24),
              CustomTextField(
                hintText: "Enter your name",
                controller: _tecName,
                prefixIcon: HugeIcon(icon: HugeIcons.strokeRoundedUser),
              ),
              const SizedBox(height: 24),
              CustomTextField(
                hintText: "Enter your email",
                controller: _tecEmail,
                prefixIcon: HugeIcon(icon: HugeIcons.strokeRoundedMail01),
              ),
              const SizedBox(height: 24),
              CustomTextField(
                hintText: "Enter your mobile number",
                controller: _tecMobile,
                prefixIcon: HugeIcon(icon: HugeIcons.strokeRoundedCall),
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
              const SizedBox(height: 24),
              StatefulBuilder(
                builder: (context, ss) {
                  return CustomTextField(
                    obscureText: !isCnfPwdVisible,
                    hintText: "Confirm your password",
                    controller: _tecCnfPassword,
                    prefixIcon: HugeIcon(
                      icon: HugeIcons.strokeRoundedLockPassword,
                    ),
                    suffixIcon: InkWell(
                      onTap: () {
                        isCnfPwdVisible = !isCnfPwdVisible;
                        ss(() {});
                      },
                      child: HugeIcon(
                        icon: isCnfPwdVisible
                            ? HugeIcons.strokeRoundedView
                            : HugeIcons.strokeRoundedViewOffSlash,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
              BlocConsumer<UserBloc, UserState>(
                builder: (context, state) {
                  return CustomButton(
                    child: state is UserLoadingState
                        ? Center(child: CircularProgressIndicator())
                        : CustomText(
                            text: "Sign Up",
                            fontSize: 20,
                            fontWeight: .w600,
                          ),
                    onPressed: () {
                      context.read<UserBloc>().add(
                        UserSignUpEvent(
                          name: _tecName.text,
                          email: _tecEmail.text,
                          mobile: _tecMobile.text,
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
                          text: "User registered successfully.!",
                          color: Colors.white,
                        ),
                      ),
                    );
                    Navigator.pop(context);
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
                onTap: () => Navigator.pop(context),
                child: RichText(
                  textAlign: .center,
                  text: TextSpan(
                    text: "Already have an account?",
                    style: TextStyle(
                      fontFamily: AppConstants.poppins,
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                    children: [
                      WidgetSpan(child: const SizedBox(width: 4)),
                      TextSpan(
                        text: "Login",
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
