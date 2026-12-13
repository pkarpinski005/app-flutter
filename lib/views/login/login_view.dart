import 'package:dsw61956/utils/app_colors.dart';
import 'package:dsw61956/utils/app_images.dart';
import 'package:dsw61956/utils/app_texts.dart';
import 'package:dsw61956/views/register/register_view.dart';
import 'package:dsw61956/views/widgets/custom_text_field.dart';
import 'package:dsw61956/views/widgets/primary_button.dart';
import 'package:dsw61956/views/widgets/social_login_button.dart';
import 'package:flutter/material.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 16),
              _logo,
              const SizedBox(height: 16),
              _signIn,
              const SizedBox(height: 32),
              _emailInput,
              const SizedBox(height: 28),
              _passwordInput,
              const SizedBox(height: 24),
              _forgetPassword,
              const SizedBox(height: 28),
              _signInButton,
              const SizedBox(height: 42),
              _orSignInWith,
              const SizedBox(height: 18),
              _socialButtons,
              const SizedBox(height: 95),
              _signUpLink(context),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget get _logo {
    return Image.asset(
      AppImages.logo,
      width: 120,
      height: 120,
    );
  }

  Widget get _signIn {
    return const Align(
      alignment: Alignment.topLeft,
      child: Text(
        AppTexts.signIn,
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: AppColors.purpleColor,
        ),
      ),
    );
  }

  Widget get _emailInput {
    return const CustomTextField(
      hintText: AppTexts.emailOrUserName,
      prefixIcon: Icons.person_outline,
    );
  }

  Widget get _passwordInput {
    return const CustomTextField(
      hintText: AppTexts.password,
      prefixIcon: Icons.lock_outline,
      isPassword: true,
    );
  }

  Widget get _forgetPassword {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: () {},
        child: const Text(
          AppTexts.forgetPassword,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.purpleColor,
          ),
        ),
      ),
    );
  }

  Widget get _signInButton {
    return PrimaryButton(
      text: AppTexts.signIn,
      onPressed: () {},
    );
  }

  Widget get _orSignInWith {
    return const Text(
      AppTexts.orSignInWith,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: AppColors.purpleColor,
      ),
    );
  }

  Widget get _socialButtons {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SocialLoginButton(
          imagePath: AppImages.google,
          onTap: () {},
        ),
        const SizedBox(width: 24),
        SocialLoginButton(
          imagePath: AppImages.facebook,
          onTap: () {},
        ),
        const SizedBox(width: 24),
        SocialLoginButton(
          imagePath: AppImages.twitter,
          onTap: () {},
        ),
        const SizedBox(width: 24),
        SocialLoginButton(
          imagePath: AppImages.linkedin,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _signUpLink(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          AppTexts.dontHaveAccount,
          style: TextStyle(
            fontSize: 15,
            color: AppColors.purpleColor,
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => const RegisterView(),
              ),
            );
          },
          child: const Text(
            AppTexts.signUp,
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