
import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/localization/app_strings.dart';
import '../auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer(const Duration(milliseconds: 2500), () {
      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = AppStrings.isArabic(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor =
        isDark ? AppColors.darkBackground : AppColors.cream;

    final primaryColor =
        isDark ? AppColors.softGreen : AppColors.deepTeal;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 112,
                height: 112,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurface
                      : AppColors.paleMint,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(
                    color: AppColors.softGreen.withOpacity(0.5),
                    width: 1.2,
                  ),
                ),
                child: Center(
                  child: Text(
                    'U',
                    style: TextStyle(
                      fontSize: 68,
                      fontWeight: FontWeight.w800,
                      color: primaryColor,
                      height: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'UniHub',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                isArabic
                    ? 'جامعتك... أقرب إليك'
                    : 'Your University, Closer to You',
                style: TextStyle(
                  fontSize: 16,
                  color: isDark
                      ? AppColors.softGreen
                      : AppColors.teal,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 65),
              SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                isArabic ? 'جاري التحميل...' : 'Loading...',
                style: TextStyle(
                  fontSize: 13,
                  color: isDark
                      ? Colors.white70
                      : AppColors.deepTeal.withOpacity(0.65),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
