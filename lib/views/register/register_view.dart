import 'package:dsw61956/utils/app_colors.dart';
import 'package:dsw61956/utils/app_texts.dart';
import 'package:dsw61956/views/login/login_view.dart';
import 'package:dsw61956/views/widgets/custom_text_field.dart';
import 'package:dsw61956/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
 final TextEditingController _fullNameController = TextEditingController();
 final TextEditingController _emailController = TextEditingController();
 final TextEditingController _passwordController = TextEditingController();
 final TextEditingController _confirmPasswordController = TextEditingController();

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
    return CustomTextField(
      controller: _fullNameController,
      hintText: AppTexts.fullName,
      prefixIcon: Icons.person_outline,
    );
  }

  Widget get _emailInput {
    return CustomTextField(
      controller: _emailController,
      hintText: AppTexts.email,
      prefixIcon: Icons.email_outlined,
    );
  }

  Widget get _passwordInput {
    return CustomTextField(
      controller: _passwordController,
      hintText: AppTexts.password,
      prefixIcon: Icons.lock_outline,
      isPassword: true,
    );
  }

  Widget get _confirmPasswordInput {
    return CustomTextField(
      controller: _confirmPasswordController,
      hintText: AppTexts.confirmPassword,
      prefixIcon: Icons.lock_outline,
      isPassword: true,
    );
  }

  Widget get _signUpButton {
    return PrimaryButton(
      text: AppTexts.signUpTitle,
      onPressed: () async {
        final fullName = _fullNameController.text;
        final email = _emailController.text;
        final password = _passwordController.text;
        final confirmPassword = _confirmPasswordController.text;

        if (password == confirmPassword) {
          print("DZIALA");
          final SharedPreferencesAsync prefs = SharedPreferencesAsync();
          await prefs.setString('email', email);
          await prefs.setString('password', password);

          if(!context.mounted) return;
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const LoginView(),
            ),
          );
        }
      },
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