import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_theme.dart';
import 'widgets/auth_widgets.dart';

/// Register screen with clean minimalist design.
class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _acceptTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _register() {
    context.goNamed(Routes.otpVerification.name, extra: _phoneController.text);
  }

  void _goToLogin() {
    context.goNamed(Routes.login.name);
  }

  void _signUpWithGoogle() {
    // TODO: Implement Google sign up
  }

  void _signUpWithApple() {
    // TODO: Implement Apple sign up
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
              // Title
              Text('Créer un\ncompte', style: LyraTextStyles.h1),
              SizedBox(height: 8.h),
              Text(
                'Rejoignez Lyra aujourd\'hui',
                style: LyraTextStyles.bodyLarge.copyWith(
                  color: LyraColors.textSecondary,
                ),
              ),
              SizedBox(height: 30.h),
              // Full name field
              LyraTextField(
                controller: _nameController,
                hintText: 'Nom complet',
                prefixIcon: Icons.person_outline,
                keyboardType: TextInputType.name,
              ),
              SizedBox(height: 14.h),
              // Phone field
              LyraTextField(
                controller: _phoneController,
                hintText: 'Numéro de téléphone',
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 14.h),
              // Password field
              LyraPasswordField(
                controller: _passwordController,
                hintText: 'Mot de passe',
              ),
              SizedBox(height: 14.h),
              // Confirm password field
              LyraPasswordField(
                controller: _confirmPasswordController,
                hintText: 'Confirmer le mot de passe',
              ),
              SizedBox(height: 16.h),
              // Terms and conditions
              TermsCheckbox(
                value: _acceptTerms,
                onChanged: (value) => setState(() => _acceptTerms = value),
              ),
              SizedBox(height: 24.h),
              // Register button
              LyraPrimaryButton(text: 'Créer un compte', onPressed: _register),
              SizedBox(height: 20.h),
              // Divider
              const AuthDivider(text: 'Ou inscrivez-vous avec'),
              SizedBox(height: 20.h),
              // Social login buttons
              Row(
                children: [
                  Expanded(
                    child: LyraSocialButton.google(onTap: _signUpWithGoogle),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: LyraSocialButton.apple(onTap: _signUpWithApple),
                  ),
                ],
              ),
              SizedBox(height: 30.h),
              // Sign in link
              AuthFooterLink(
                text: 'Déjà un compte ? ',
                linkText: 'Se connecter',
                onTap: _goToLogin,
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
