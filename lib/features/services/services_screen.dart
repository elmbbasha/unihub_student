import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/localization/app_strings.dart';
import '../printing/print_pdf_screen.dart';
import '../documents/official_documents_screen.dart';
import '../queue/screens/queue_screen.dart';
import '../unimind/screens/unimind_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ar = AppStrings.isArabic(context);

    String tr(String a, String e) => ar ? a : e;

    final services = [
      _ServiceData(
        title: tr('طباعة ملفات PDF', 'Print PDF'),
        subtitle: tr('ارفع ملفاتك وحدد إعدادات الطباعة', 'Upload files and choose print settings'),
        icon: Icons.print_outlined,
        color: const Color(0xFFDCEBE5),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const PrintPdfScreen(),
            ),
          );
        },
      ),
      _ServiceData(
        title: tr('حجز دور', 'Book a Queue'),
        subtitle: tr('احجز تذكرة وتابع دورك', 'Book a ticket and track your turn'),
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
      _ServiceData(
        title: tr('المستندات الرسمية', 'Official Documents'),
        subtitle: tr('اطلب الشهادات والمستندات الجامعية', 'Request university documents'),
        icon: Icons.description_outlined,
        color: const Color(0xFFE8EAF3),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const OfficialDocumentsScreen(),
            ),
          );
        },
      ),
      _ServiceData(
        title: tr('المساعد الجامعي', 'UniMind AI'),
        subtitle: tr('اسأل عن الدراسة والخدمات الجامعية', 'Ask about study and campus services'),
        icon: Icons.auto_awesome_outlined,
        color: const Color(0xFFE7EFE9),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const UniMindScreen(),
            ),
          );
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(tr('الخدمات', 'Services')),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: services.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          final service = services[index];

          return Material(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.darkSurface
                : Colors.white,
            borderRadius: BorderRadius.circular(18),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: service.onTap,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: service.color,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        service.icon,
                        color: AppColors.deepTeal,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            service.subtitle,
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.color
                                  ?.withOpacity(0.65),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ServiceData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ServiceData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
