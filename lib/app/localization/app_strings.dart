
import 'package:flutter/material.dart';

class AppStrings {
  static bool isArabic(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'ar';
  }

  static String welcome(BuildContext context) {
    return isArabic(context)
        ? 'مرحباً بك في UniHub'
        : 'Welcome to UniHub';
  }

  static String appName(BuildContext context) => 'UniHub';

  static String language(BuildContext context) {
    return isArabic(context) ? 'اللغة' : 'Language';
  }

  static String theme(BuildContext context) {
    return isArabic(context) ? 'المظهر' : 'Appearance';
  }
}
