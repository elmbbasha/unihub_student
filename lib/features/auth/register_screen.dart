import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import 'auth_widgets.dart';
import 'otp_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final name = TextEditingController();
  final universityId = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  String? academicYear;
  bool acceptedTerms = false;

  @override
  void dispose() {
    name.dispose();
    universityId.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }

  void continueRegistration() {
    if (name.text.trim().isEmpty ||
        universityId.text.trim().isEmpty ||
        email.text.trim().isEmpty ||
        phone.text.trim().isEmpty ||
        password.text.isEmpty ||
        academicYear == null ||
        !acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authText(
              context,
              'يرجى استكمال البيانات والموافقة على الشروط',
              'Complete all fields and accept the terms',
            ),
          ),
        ),
      );
      return;
    }

    if (!email.text.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authText(
              context,
              'البريد الإلكتروني غير صحيح',
              'Invalid email address',
            ),
          ),
        ),
      );
      return;
    }

    if (password.text.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authText(
              context,
              'كلمة المرور يجب ألا تقل عن 8 أحرف',
              'Password must be at least 8 characters',
            ),
          ),
        ),
      );
      return;
    }

    if (password.text != confirmPassword.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authText(
              context,
              'كلمتا المرور غير متطابقتين',
              'Passwords do not match',
            ),
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OtpScreen(email: email.text.trim()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      imagePath: 'assets/images/students.jpg',
      headerStyle: AuthHeaderStyle.rounded,
      headerTitle: authText(context, 'انضم إلى UniHub', 'Join UniHub'),
      headerSubtitle: authText(
        context,
        'ابدأ رحلتك الجامعية الرقمية معنا',
        'Start your digital university journey with us',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthField(
            label: authText(context, 'الاسم بالكامل', 'Full Name'),
            hint: authText(context, 'أدخل اسمك', 'Enter your full name'),
            icon: Icons.person_outline,
            controller: name,
          ),
          const SizedBox(height: 16),
          AuthField(
            label: authText(context, 'الرقم الجامعي', 'University ID'),
            hint: 'University ID',
            icon: Icons.badge_outlined,
            keyboardType: TextInputType.number,
            controller: universityId,
          ),
          const SizedBox(height: 16),
          AuthField(
            label: authText(context, 'البريد الإلكتروني', 'Email'),
            hint: 'example@university.edu',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            controller: email,
          ),
          const SizedBox(height: 16),
          AuthField(
            label: authText(context, 'رقم الهاتف', 'Phone Number'),
            hint: '+20',
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            controller: phone,
          ),
          const SizedBox(height: 16),
          Text(
            authText(context, 'الفرقة الدراسية', 'Academic Year'),
            style: const TextStyle(
              color: AppColors.deepTeal,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 9),
          DropdownButtonFormField<String>(
            value: academicYear,
            decoration: InputDecoration(
              prefixIcon: const Icon(
                Icons.school_outlined,
                color: AppColors.teal,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              filled: true,
            ),
            hint: Text(authText(context, 'اختر الفرقة', 'Select year')),
            items: [
              DropdownMenuItem(
                value: '1',
                child: Text(authText(context, 'الفرقة الأولى', 'First Year')),
              ),
              DropdownMenuItem(
                value: '2',
                child: Text(authText(context, 'الفرقة الثانية', 'Second Year')),
              ),
              DropdownMenuItem(
                value: '3',
                child: Text(authText(context, 'الفرقة الثالثة', 'Third Year')),
              ),
              DropdownMenuItem(
                value: '4',
                child: Text(authText(context, 'الفرقة الرابعة', 'Fourth Year')),
              ),
              DropdownMenuItem(
                value: '5',
                child: Text(authText(context, 'الفرقة الخامسة', 'Fifth Year')),
              ),
            ],
            onChanged: (value) => setState(() => academicYear = value),
          ),
          const SizedBox(height: 16),
          AuthField(
            label: authText(context, 'كلمة المرور', 'Password'),
            hint: '••••••••',
            icon: Icons.lock_outline,
            password: true,
            controller: password,
          ),
          const SizedBox(height: 16),
          AuthField(
            label: authText(context, 'تأكيد كلمة المرور', 'Confirm Password'),
            hint: '••••••••',
            icon: Icons.lock_outline,
            password: true,
            controller: confirmPassword,
          ),
          const SizedBox(height: 15),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            activeColor: AppColors.teal,
            value: acceptedTerms,
            onChanged: (value) {
              setState(() => acceptedTerms = value ?? false);
            },
            title: Text(
              authText(
                context,
                'أوافق على الشروط والأحكام وسياسة الخصوصية',
                'I agree to the Terms and Privacy Policy',
              ),
              style: const TextStyle(fontSize: 12),
            ),
            controlAffinity: ListTileControlAffinity.leading,
          ),
          const SizedBox(height: 20),
          AuthButton(
            text: authText(context, 'متابعة', 'Continue'),
            onPressed: continueRegistration,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
