import 'package:dsw61956/utils/app_colors.dart';
import 'package:dsw61956/utils/app_images.dart';
import 'package:dsw61956/utils/app_texts.dart';
import 'package:dsw61956/views/register/register_view.dart';
import 'package:dsw61956/views/widgets/custom_text_field.dart';
import 'package:dsw61956/views/widgets/primary_button.dart';
import 'package:dsw61956/views/widgets/social_login_button.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dsw61956/views/home/home_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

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
    return CustomTextField(
      controller: _emailController,
      hintText: AppTexts.emailOrUserName,
      prefixIcon: Icons.person_outline,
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
      onPressed: () async{
        final prefs = await SharedPreferences.getInstance();
        final enteredEmail = _emailController.text;
        final enteredPassword = _passwordController.text;
        final savedEmail = await prefs.getString('email');
        final savedPassword = await prefs.getString('password');

        if(enteredEmail == savedEmail && enteredPassword == savedPassword){
          Navigator.pushReplacement(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const HomeView(),
            ),
          );
        }else{
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Nieprawidłowy e-mail lub hasło'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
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