import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_theme.dart';
import 'widgets/auth_primary_button.dart';
import 'widgets/auth_wave_clipper.dart';

/// OTP Verification screen with gradient background and white bottom section.
class OtpVerificationView extends StatefulWidget {
  const OtpVerificationView({super.key, this.email});

  final String? email;

  @override
  State<OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<OtpVerificationView> {
  final List<TextEditingController> _otpControllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  int _resendSeconds = 30;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  @override
  void dispose() {
    for (final controller in _otpControllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _startResendTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        if (_resendSeconds > 0) {
          _resendSeconds--;
        } else {
          _canResend = true;
        }
      });
      return _resendSeconds > 0;
    });
  }

  void _resendOtp() {
    if (!_canResend) return;
    // TODO: Implement resend OTP logic
    setState(() {
      _resendSeconds = 30;
      _canResend = false;
    });
    _startResendTimer();
  }

  void _verifyOtp() {
    final otp = _otpControllers.map((c) => c.text).join();
    if (otp.length == 4) {
      // TODO: Implement OTP verification logic
      context.goNamed(Routes.home.name);
    }
  }

  void _onOtpChanged(String value, int index) {
    if (value.length == 1 && index < 3) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    // Auto verify when all fields are filled
    if (_otpControllers.every((c) => c.text.isNotEmpty)) {
      _verifyOtp();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              LyraColors.primary,
              LyraColors.primary.withOpacity(0.85),
              const Color(0xFF6B3FA0),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Top section - Header
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.h),
                    // Back button
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: LyraColors.textInverted,
                        size: 22.w,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    // Title
                    Text(
                      'Vérification',
                      style: GoogleFonts.poppins(
                        fontSize: 32.sp,
                        fontWeight: FontWeight.w700,
                        color: LyraColors.textInverted,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Entrez le code envoyé à votre email',
                      style: GoogleFonts.poppins(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: LyraColors.textInverted.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom section - White form area
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 480.h,
              child: ClipPath(
                clipper: AuthWaveClipper(),
                child: Container(
                  color: LyraColors.surface,
                  padding: EdgeInsets.fromLTRB(24.w, 50.h, 24.w, 24.h),
                  child: Column(
                    children: [
                      SizedBox(height: 20.h),
                      // Email display
                      if (widget.email != null)
                        Text(
                          widget.email!,
                          style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: LyraColors.textPrimary,
                          ),
                        ),
                      SizedBox(height: 30.h),
                      // OTP input fields
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(4, (index) {
                          return Container(
                            margin: EdgeInsets.symmetric(horizontal: 8.w),
                            width: 60.w,
                            height: 60.w,
                            decoration: BoxDecoration(
                              color: LyraColors.surface,
                              borderRadius: BorderRadius.circular(12.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                              border: Border.all(
                                color: _focusNodes[index].hasFocus
                                    ? LyraColors.primary
                                    : LyraColors.disabled,
                                width: 1.5,
                              ),
                            ),
                            child: TextField(
                              controller: _otpControllers[index],
                              focusNode: _focusNodes[index],
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              maxLength: 1,
                              style: GoogleFonts.poppins(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w600,
                                color: LyraColors.textPrimary,
                              ),
                              decoration: const InputDecoration(
                                counterText: '',
                                border: InputBorder.none,
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: (value) => _onOtpChanged(value, index),
                            ),
                          );
                        }),
                      ),
                      SizedBox(height: 30.h),
                      // Resend timer
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Vous n'avez pas reçu le code ? ",
                            style: GoogleFonts.poppins(
                              fontSize: 13.sp,
                              color: LyraColors.textSecondary,
                            ),
                          ),
                          GestureDetector(
                            onTap: _canResend ? _resendOtp : null,
                            child: Text(
                              _canResend
                                  ? 'Renvoyer'
                                  : 'Renvoyer dans ${_resendSeconds}s',
                              style: GoogleFonts.poppins(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w600,
                                color: _canResend
                                    ? LyraColors.primary
                                    : LyraColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Verify button
                      AuthPrimaryButton(text: 'Vérifier', onPressed: _verifyOtp),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
