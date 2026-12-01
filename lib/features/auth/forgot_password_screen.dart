import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import 'auth_widgets.dart';
import 'otp_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void sendCode() {
    final email = emailController.text.trim();

    if (!email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authText(
              context,
              'أدخل بريدًا إلكترونيًا صحيحًا',
              'Enter a valid email address',
            ),
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OtpScreen(email: email),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      imagePath: 'assets/images/library.jpg',
      headerStyle: AuthHeaderStyle.compact,
      headerTitle: authText(
        context,
        'استعادة كلمة المرور',
        'Forgot Password',
      ),
      headerSubtitle: authText(
        context,
        'لا تقلق، سنساعدك في استعادة حسابك',
        'Do not worry, we will help you recover your account',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthTitle(
            title: authText(
              context,
              'استعادة كلمة المرور',
              'Forgot Password',
            ),
            subtitle: authText(
              context,
              'أدخل بريدك الإلكتروني لإرسال رمز التحقق',
              'Enter your email to receive a verification code',
            ),
          ),
          const SizedBox(height: 35),
          const Icon(
            Icons.lock_reset_rounded,
            size: 75,
            color: AppColors.teal,
          ),
          const SizedBox(height: 30),
          AuthField(
            label: authText(context, 'البريد الإلكتروني', 'Email Address'),
            hint: 'example@university.edu',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            controller: emailController,
          ),
          const SizedBox(height: 28),
          AuthButton(
            text: authText(context, 'إرسال رمز التحقق', 'Send Verification Code'),
            onPressed: sendCode,
          ),
        ],
      ),
    );
  }
}
