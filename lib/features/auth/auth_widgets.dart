
import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/localization/app_strings.dart';

enum AuthHeaderStyle {
  wave,
  rounded,
  compact,
}

class AuthBackground extends StatelessWidget {
  final Widget child;
  final String imagePath;
  final String headerTitle;
  final String headerSubtitle;
  final AuthHeaderStyle headerStyle;

  const AuthBackground({
    super.key,
    required this.child,
    required this.imagePath,
    required this.headerTitle,
    required this.headerSubtitle,
    this.headerStyle = AuthHeaderStyle.wave,
  });

  @override
  Widget build(BuildContext context) {
    final height = headerStyle == AuthHeaderStyle.compact ? 205.0 : 265.0;

    Widget header = Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.deepTeal,
                    AppColors.teal,
                    AppColors.softGreen,
                  ],
                ),
              ),
            );
          },
        ),

        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.deepTeal.withOpacity(0.68),
                AppColors.deepTeal.withOpacity(0.38),
                AppColors.deepTeal.withOpacity(0.82),
              ],
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.35),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'U',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 29,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 11),
                  const Text(
                    'UniHub',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              Text(
                headerTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                headerSubtitle,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.94),
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    if (headerStyle == AuthHeaderStyle.wave) {
      header = ClipPath(
        clipper: AuthWaveClipper(),
        child: header,
      );
    } else {
      header = ClipRRect(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        child: header,
      );
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: height,
              width: double.infinity,
              child: header,
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 25),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: AppColors.softGreen.withOpacity(0.25),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.deepTeal.withOpacity(0.06),
                        blurRadius: 20,
                        offset: const Offset(0, 7),
                      ),
                    ],
                  ),
                  child: child,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AuthWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, size.height - 35);

    path.cubicTo(
      size.width * 0.25,
      size.height + 5,
      size.width * 0.35,
      size.height - 12,
      size.width * 0.52,
      size.height - 23,
    );

    path.cubicTo(
      size.width * 0.72,
      size.height - 42,
      size.width * 0.82,
      size.height - 5,
      size.width,
      size.height - 30,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class AuthTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthTitle({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.deepTeal,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyMedium?.color
                ?.withOpacity(0.65),
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class AuthField extends StatefulWidget {
  final String label;
  final String hint;
  final IconData icon;
  final bool password;
  final TextInputType keyboardType;
  final TextEditingController? controller;

  const AuthField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    this.password = false,
    this.keyboardType = TextInputType.text,
    this.controller,
  });

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  bool hidden = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            color: AppColors.deepTeal,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 9),
        TextFormField(
          controller: widget.controller,
          obscureText: widget.password && hidden,
          keyboardType: widget.keyboardType,
          decoration: InputDecoration(
            hintText: widget.hint,
            prefixIcon: Icon(
              widget.icon,
              color: AppColors.teal,
            ),
            suffixIcon: widget.password
                ? IconButton(
                    onPressed: () {
                      setState(() => hidden = !hidden);
                    },
                    icon: Icon(
                      hidden
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}

class AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const AuthButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

String authText(BuildContext context, String ar, String en) {
  return AppStrings.isArabic(context) ? ar : en;
}
