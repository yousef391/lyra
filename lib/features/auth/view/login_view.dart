import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_theme.dart';
import 'widgets/auth_widgets.dart';

/// Login screen with clean minimalist design.
class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    context.goNamed(Routes.home.name);
  }

  void _goToRegister() {
    context.goNamed(Routes.register.name);
  }

  void _forgotPassword() {
    // TODO: Implement forgot password
  }

  void _loginWithGoogle() {
    // TODO: Implement Google login
  }

  void _loginWithApple() {
    // TODO: Implement Apple login
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo at top center
              Center(
                child: Image.asset(
                  'assets/logo.png',
                  width: 120.w,
                  height: 100.h,
                ),
              ),
              SizedBox(height: 10.h),
              // Welcome text
              Text('Bienvenue !', style: LyraTextStyles.h1),
              SizedBox(height: 8.h),
              Text(
                'Connectez-vous pour continuer',
                style: LyraTextStyles.bodyLarge.copyWith(
                  color: LyraColors.textSecondary,
                ),
              ),
              SizedBox(height: 40.h),
              // Phone field
              LyraTextField(
                controller: _phoneController,
                hintText: 'Numéro de téléphone',
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 16.h),
              // Password field
              LyraPasswordField(
                controller: _passwordController,
                hintText: 'Mot de passe',
              ),
              SizedBox(height: 12.h),
              // Forgot password
              Align(
                alignment: Alignment.centerRight,
                child: LyraTextButton(
                  text: 'Mot de passe oublié ?',
                  onPressed: _forgotPassword,
                ),
              ),
              SizedBox(height: 30.h),
              // Login button
              LyraPrimaryButton(text: 'Se connecter', onPressed: _login),
              SizedBox(height: 24.h),
              // Divider
              const AuthDivider(text: 'Ou continuer avec'),
              SizedBox(height: 24.h),
              // Social login buttons
              Row(
                children: [
                  Expanded(
                    child: LyraSocialButton.google(onTap: _loginWithGoogle),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: LyraSocialButton.apple(onTap: _loginWithApple),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              // Sign up link
              AuthFooterLink(
                text: "Pas encore de compte ? ",
                linkText: "S'inscrire",
                onTap: _goToRegister,
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
