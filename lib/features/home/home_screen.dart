import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/localization/app_strings.dart';
import '../services/services_screen.dart';
import '../printing/print_pdf_screen.dart';
import '../queue/screens/queue_screen.dart';
import '../unimind/screens/unimind_screen.dart';
import '../documents/official_documents_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onWalletTap;

  const HomeScreen({
    super.key,
    required this.onWalletTap,
  });

  bool get _unused => false;

  @override
  Widget build(BuildContext context) {
    final ar = AppStrings.isArabic(context);
    final dark = Theme.of(context).brightness == Brightness.dark;

    String tr(String a, String e) => ar ? a : e;

    final textColor = dark ? Colors.white : AppColors.deepTeal;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.paleMint,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      color: AppColors.deepTeal,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tr('مرحباً بك 👋', 'Welcome 👋'),
                          style: TextStyle(
                            fontSize: 13,
                            color: textColor.withOpacity(0.65),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          tr('طالب UniHub', 'UniHub Student'),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: dark
                          ? AppColors.darkSurface
                          : AppColors.paleMint,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Wallet card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.deepTeal,
                      AppColors.teal,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.account_balance_wallet_outlined,
                          color: Colors.white70,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          tr('رصيد المحفظة', 'Wallet Balance'),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '— EGP',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton.icon(
                        onPressed: onWalletTap,
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.deepTeal,
                        ),
                        icon: const Icon(Icons.add, size: 18),
                        label: Text(tr('شحن المحفظة', 'Top Up')),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Quick services title
              _SectionHeader(
                title: tr('الخدمات السريعة', 'Quick Services'),
                action: tr('عرض الكل', 'View All'),
                onTap: () => _openServices(context),
              ),

              const SizedBox(height: 14),

              SizedBox(
                height: 132,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _ServiceCard(
                      title: tr('طباعة ملفات', 'Print PDF'),
                      subtitle: tr('ارفع واطبع ملفاتك', 'Upload and print'),
                      icon: Icons.print_rounded,
                      color: AppColors.paleMint,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PrintPdfScreen(),
                          ),
                        );
                      },
                    ),
                    _ServiceCard(
                      title: tr('حجز دور', 'Book a Queue'),
                      subtitle: tr('احجز دورك بسهولة', 'Book your turn'),
                      icon: Icons.confirmation_number_outlined,
                      color: const Color(0xFFF1E8D9),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const QueueScreen(),
                          ),
                        );
                      },
                    ),
                    _ServiceCard(
                      title: 'UniMind AI',
                      subtitle: tr('مساعدك الجامعي', 'Your campus assistant'),
                      icon: Icons.auto_awesome_rounded,
                      color: const Color(0xFFE7E8F2),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const UniMindScreen(),
                          ),
                        );
                      },
                    ),
                    _ServiceCard(
                      title: tr('المستندات', 'Documents'),
                      subtitle: tr('طلباتك الجامعية', 'Official documents'),
                      icon: Icons.description_outlined,
                      color: const Color(0xFFE9EFE8),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const OfficialDocumentsScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Announcements
              _SectionHeader(
                title: tr('إعلانات الجامعة', 'University Announcements'),
                action: tr('عرض الكل', 'View All'),
                onTap: () {},
              ),

              const SizedBox(height: 14),

              Container(
                height: 155,
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: dark
                      ? AppColors.darkSurface
                      : AppColors.paleMint,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            tr('ابقَ على اطلاع', 'Stay Updated'),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            tr(
                              'ستظهر هنا آخر الإعلانات والأخبار الرسمية للجامعة.',
                              'Official university news and announcements will appear here.',
                            ),
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.5,
                              color: textColor.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(
                      Icons.campaign_outlined,
                      size: 52,
                      color: dark
                          ? AppColors.softGreen
                          : AppColors.teal,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Recent requests
              _SectionHeader(
                title: tr('أحدث الطلبات', 'Recent Requests'),
                action: tr('عرض الكل', 'View All'),
                onTap: () => _openServices(context),
              ),

              const SizedBox(height: 14),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 25,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: dark ? AppColors.darkSurface : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox_outlined,
                      size: 38,
                      color: AppColors.softGreen,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      tr('لا توجد طلبات حتى الآن', 'No requests yet'),
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      tr(
                        'ستظهر طلباتك الأخيرة هنا',
                        'Your recent requests will appear here',
                      ),
                      style: TextStyle(
                        fontSize: 12,
                        color: textColor.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openServices(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ServicesScreen(),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String action;
  final VoidCallback onTap;

  const _SectionHeader({
    required this.title,
    required this.action,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        TextButton(
          onPressed: onTap,
          child: Text(action),
        ),
      ],
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ServiceCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 155,
        margin: const EdgeInsetsDirectional.only(end: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 26, color: AppColors.deepTeal),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.deepTeal,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                color: AppColors.deepTeal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
