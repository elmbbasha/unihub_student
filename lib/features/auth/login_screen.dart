import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import 'auth_widgets.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';
import '../home/main_navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool rememberMe = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authText(
              context,
              'من فضلك أدخل البريد وكلمة المرور',
              'Please enter your email and password',
            ),
          ),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const MainNavigationScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mutedColor =
        Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.65) ??
            AppColors.deepTeal.withOpacity(0.65);

    return AuthBackground(
      imagePath: 'assets/images/campus.jpg',
      headerStyle: AuthHeaderStyle.wave,
      headerTitle: authText(
        context,
        'أهلاً بعودتك',
        'Welcome Back',
      ),
      headerSubtitle: authText(
        context,
        'سجل دخولك واستمتع بخدمات جامعتك في مكان واحد',
        'Sign in and enjoy your university services in one place',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            authText(context, 'تسجيل الدخول', 'Sign In'),
            style: const TextStyle(
              color: AppColors.deepTeal,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            authText(
              context,
              'أدخل بيانات حسابك للمتابعة',
              'Enter your account details to continue',
            ),
            style: TextStyle(
              color: mutedColor,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 25),
          AuthField(
            label: authText(
              context,
              'البريد الإلكتروني',
              'Email Address',
            ),
            hint: 'example@university.edu',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            controller: emailController,
          ),
          const SizedBox(height: 20),
          AuthField(
            label: authText(context, 'كلمة المرور', 'Password'),
            hint: authText(
              context,
              'أدخل كلمة المرور',
              'Enter password',
            ),
            icon: Icons.lock_outline,
            password: true,
            controller: passwordController,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Checkbox(
                value: rememberMe,
                activeColor: AppColors.teal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                onChanged: (value) {
                  setState(() => rememberMe = value ?? false);
                },
              ),
              Expanded(
                child: Text(
                  authText(context, 'تذكرني', 'Remember Me'),
                  style: TextStyle(
                    color: mutedColor,
                    fontSize: 13,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ForgotPasswordScreen(),
                    ),
                  );
                },
                child: Text(
                  authText(
                    context,
                    'نسيت كلمة المرور؟',
                    'Forgot Password?',
                  ),
                  style: const TextStyle(
                    color: AppColors.teal,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 17),
          AuthButton(
            text: authText(context, 'تسجيل الدخول', 'Sign In'),
            onPressed: login,
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Expanded(
                child: Divider(color: Color(0xFFE5EAE5)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 13),
                child: Text(
                  authText(context, 'أو', 'OR'),
                  style: TextStyle(
                    color: mutedColor,
                    fontSize: 12,
                  ),
                ),
              ),
              const Expanded(
                child: Divider(color: Color(0xFFE5EAE5)),
              ),
            ],
          ),
          const SizedBox(height: 19),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 52),
              foregroundColor: AppColors.teal,
              side: const BorderSide(
                color: AppColors.teal,
                width: 1.2,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RegisterScreen(),
                ),
              );
            },
            child: Text(
              authText(
                context,
                'إنشاء حساب جديد',
                'Create New Account',
              ),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              authText(
                context,
                'بوابتك الرقمية لكل خدمات الجامعة',
                'Your digital gateway to university services',
              ),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: mutedColor,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
