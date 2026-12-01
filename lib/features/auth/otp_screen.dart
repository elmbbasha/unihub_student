import 'dart:async';

import 'package:flutter/material.dart';

import 'auth_widgets.dart';
import 'login_screen.dart';

class OtpScreen extends StatefulWidget {
  final String email;

  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final List<TextEditingController> controllers =
      List.generate(6, (_) => TextEditingController());

  int seconds = 60;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;

      if (seconds > 0) {
        setState(() => seconds--);
      } else {
        t.cancel();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    for (final controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void verify() {
    final code = controllers.map((c) => c.text).join();

    if (code.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authText(
              context,
              'أدخل رمز التحقق المكون من 6 أرقام',
              'Enter the 6-digit verification code',
            ),
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          authText(
            context,
            'سيتم التحقق من الرمز عند ربط الباك إند',
            'OTP verification will be connected to the backend',
          ),
        ),
      ),
    );

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      imagePath: 'assets/images/verification.jpg',
      headerStyle: AuthHeaderStyle.compact,
      headerTitle: authText(context, 'تأكيد الحساب', 'Verify Account'),
      headerSubtitle: authText(
        context,
        'أدخل رمز التحقق المرسل إلى ${widget.email}',
        'Enter the verification code sent to ${widget.email}',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) {
                return SizedBox(
                  width: 43,
                  height: 58,
                  child: TextField(
                    controller: controllers[index],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    decoration: InputDecoration(
                      counterText: '',
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty && index < 5) {
                        FocusScope.of(context).nextFocus();
                      }
                      if (value.isEmpty && index > 0) {
                        FocusScope.of(context).previousFocus();
                      }
                    },
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 25),
          Center(
            child: Text(
              seconds > 0
                  ? '${authText(context, 'إعادة الإرسال بعد', 'Resend code in')} $seconds ${authText(context, 'ثانية', 'sec')}'
                  : authText(
                      context,
                      'يمكنك طلب رمز جديد',
                      'You can request a new code',
                    ),
            ),
          ),
          TextButton(
            onPressed: seconds == 0
                ? () {
                    setState(() => seconds = 60);
                  }
                : null,
            child: Text(authText(context, 'إعادة إرسال الرمز', 'Resend Code')),
          ),
          const SizedBox(height: 25),
          AuthButton(
            text: authText(context, 'تأكيد', 'Verify'),
            onPressed: verify,
          ),
        ],
      ),
    );
  }
}
