import 'package:dsw61956/utils/app_colors.dart';
import 'package:dsw61956/utils/app_texts.dart';
import 'package:dsw61956/views/widgets/custom_text_field.dart';
import 'package:dsw61956/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _backButton(context),
              const SizedBox(height: 48),
              _signUpTitle,
              const SizedBox(height: 36),
              _fullNameInput,
              const SizedBox(height: 28),
              _emailInput,
              const SizedBox(height: 28),
              _passwordInput,
              const SizedBox(height: 28),
              _confirmPasswordInput,
              const SizedBox(height: 48),
              _signUpButton,
              const SizedBox(height: 56),
              _signInLink(context),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _backButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.arrow_back_ios_new,
            size: 16,
            color: AppColors.purpleColor,
          ),
          SizedBox(width: 4),
          Text(
            AppTexts.back,
            style: TextStyle(
              fontSize: 15,
              color: AppColors.purpleColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget get _signUpTitle {
    return const Text(
      AppTexts.signUpTitle,
      style: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        color: AppColors.purpleColor,
      ),
    );
  }

  Widget get _fullNameInput {
    return const CustomTextField(
      hintText: AppTexts.fullName,
      prefixIcon: Icons.person_outline,
    );
  }

  Widget get _emailInput {
    return const CustomTextField(
      hintText: AppTexts.email,
      prefixIcon: Icons.email_outlined,
    );
  }

  Widget get _passwordInput {
    return const CustomTextField(
      hintText: AppTexts.password,
      prefixIcon: Icons.lock_outline,
      isPassword: true,
    );
  }

  Widget get _confirmPasswordInput {
    return const CustomTextField(
      hintText: AppTexts.confirmPassword,
      prefixIcon: Icons.lock_outline,
      isPassword: true,
    );
  }

  Widget get _signUpButton {
    return PrimaryButton(
      text: AppTexts.signUpTitle,
      onPressed: () {},
    );
  }

  Widget _signInLink(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          AppTexts.alreadyHaveAccount,
          style: TextStyle(
            fontSize: 15,
            color: AppColors.purpleColor,
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Text(
            AppTexts.signIn,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.purpleColor,
            ),
          ),
        ),
      ],
    );
  }
}