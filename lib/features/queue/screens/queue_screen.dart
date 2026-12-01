
import 'package:flutter/material.dart';

class QueueScreen extends StatefulWidget {
  const QueueScreen({super.key});

  @override
  State<QueueScreen> createState() => _QueueScreenState();
}

class _QueueScreenState extends State<QueueScreen> {
  String? _selectedDepartment;
  String? _selectedService;

  Map<String, dynamic>? _activeTicket;
  final List<Map<String, dynamic>> _history = [];

  bool get _isArabic =>
      Localizations.localeOf(context).languageCode == 'ar';

  String t(String ar, String en) => _isArabic ? ar : en;

  final List<Map<String, dynamic>> _departments = [
    {
      'id': 'student',
      'ar': 'شؤون الطلاب',
      'en': 'Student Affairs',
      'icon': Icons.school_outlined,
      'servicesAr': ['الاستفسارات الطلابية', 'تقديم طلب جامعي', 'تعديل البيانات'],
      'servicesEn': ['Student Inquiries', 'University Request', 'Update Information'],
    },
    {
      'id': 'financial',
      'ar': 'الشؤون المالية',
      'en': 'Financial Affairs',
      'icon': Icons.account_balance_wallet_outlined,
      'servicesAr': ['استفسار عن الرسوم', 'إيصالات الدفع', 'مشكلة في الدفع'],
      'servicesEn': ['Fee Inquiry', 'Payment Receipts', 'Payment Issue'],
    },
    {
      'id': 'complaints',
      'ar': 'الشكاوى والتظلمات',
      'en': 'Complaints & Appeals',
      'icon': Icons.support_agent_outlined,
      'servicesAr': ['تقديم شكوى', 'تقديم تظلم', 'متابعة شكوى'],
      'servicesEn': ['Submit Complaint', 'Submit Appeal', 'Track Complaint'],
    },
  ];

  void _bookTicket() {
    if (_selectedDepartment == null || _selectedService == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            t('اختر القسم والخدمة أولًا', 'Choose a department and service first'),
          ),
        ),
      );
      return;
    }

    if (_activeTicket != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            t(
              'لديك تذكرة نشطة بالفعل. أنهِها أو ألغها أولًا.',
              'You already have an active ticket. Complete or cancel it first.',
            ),
          ),
        ),
      );
      return;
    }

    final department = _departments.firstWhere(
      (item) => item['id'] == _selectedDepartment,
    );

    final services = _isArabic
        ? department['servicesAr'] as List<String>
        : department['servicesEn'] as List<String>;

    final ticketNumber =
        'Q-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    setState(() {
      _activeTicket = {
        'number': ticketNumber,
        'department': _isArabic
            ? department['ar']
            : department['en'],
        'service': services[
          (department['servicesAr'] as List<String>)
              .indexOf(_selectedService!)
        ],
        'createdAt': DateTime.now(),
        'status': 'Active',
      };
    });
  }

  void _cancelTicket() {
    if (_activeTicket == null) return;

    final ticket = Map<String, dynamic>.from(_activeTicket!);

    setState(() {
      ticket['status'] = 'Cancelled';
      ticket['finishedAt'] = DateTime.now();
      _history.insert(0, ticket);
      _activeTicket = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(t('تم إلغاء التذكرة التجريبية', 'Demo ticket cancelled')),
      ),
    );
  }

  void _completeDemoTicket() {
    if (_activeTicket == null) return;

    final ticket = Map<String, dynamic>.from(_activeTicket!);

    setState(() {
      ticket['status'] = 'Completed';
      ticket['finishedAt'] = DateTime.now();
      _history.insert(0, ticket);
      _activeTicket = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t('حجز الدور', 'Book a Queue')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.confirmation_number_outlined,
                  size: 40,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t('احجز دورك بسهولة', 'Get your queue ticket'),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        t(
                          'اختر القسم والخدمة للحصول على تذكرة.',
                          'Choose a department and service to get a ticket.',
                        ),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          if (_activeTicket == null) ...[
            Text(
              t('اختر القسم', 'Select department'),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            ..._departments.map((department) {
              final selected = _selectedDepartment == department['id'];

              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(
                    color: selected
                        ? theme.colorScheme.primary
                        : theme.dividerColor.withValues(alpha: 0.3),
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: ListTile(
                  leading: Icon(
                    department['icon'] as IconData,
                    color: theme.colorScheme.primary,
                  ),
                  title: Text(
                    _isArabic
                        ? department['ar'] as String
                        : department['en'] as String,
                  ),
                  trailing: selected
                      ? Icon(Icons.check_circle,
                          color: theme.colorScheme.primary)
                      : const Icon(Icons.chevron_right),
                  onTap: () {
                    setState(() {
                      _selectedDepartment = department['id'] as String;
                      _selectedService = null;
                    });
                  },
                ),
              );
            }),

            if (_selectedDepartment != null) ...[
              const SizedBox(height: 18),
              Text(
                t('اختر الخدمة', 'Select service'),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              Builder(
                builder: (context) {
                  final department = _departments.firstWhere(
                    (item) => item['id'] == _selectedDepartment,
                  );

                  final services = _isArabic
                      ? department['servicesAr'] as List<String>
                      : department['servicesEn'] as List<String>;

                  return Column(
                    children: services.map((service) {
                      return RadioListTile<String>(
                        value: service,
                        groupValue: _selectedService,
                        title: Text(service),
                        contentPadding: EdgeInsets.zero,
                        onChanged: (value) {
                          setState(() => _selectedService = value);
                        },
                      );
                    }).toList(),
                  );
                },
              ),

              const SizedBox(height: 18),
              SizedBox(
                height: 52,
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _bookTicket,
                  icon: const Icon(Icons.confirmation_number_outlined),
                  label: Text(t('احجز التذكرة', 'Book Ticket')),
                ),
              ),
            ],
          ] else ...[
            Text(
              t('تذكرتك الحالية', 'Your Active Ticket'),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text(
                    t('رقم التذكرة', 'Ticket Number'),
                    style: TextStyle(
                      color: theme.colorScheme.onPrimary.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _activeTicket!['number'] as String,
                    style: TextStyle(
                      color: theme.colorScheme.onPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(color: Colors.white38, height: 28),
                  _ticketInfo(
                    t('القسم', 'Department'),
                    _activeTicket!['department'] as String,
                    theme.colorScheme.onPrimary,
                  ),
                  const SizedBox(height: 12),
                  _ticketInfo(
                    t('الخدمة', 'Service'),
                    _activeTicket!['service'] as String,
                    theme.colorScheme.onPrimary,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.notifications_active_outlined),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      t(
                        'سيتم عرض رقم الدور الحالي وعدد المنتظرين والوقت المتوقع عند ربط النظام بخادم الجامعة.',
                        'Current turn, people waiting and estimated time will appear after university server integration.',
                      ),
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            OutlinedButton.icon(
              onPressed: _cancelTicket,
              icon: const Icon(Icons.cancel_outlined),
              label: Text(t('إلغاء التذكرة', 'Cancel Ticket')),
              style: OutlinedButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),

            const SizedBox(height: 10),

            TextButton(
              onPressed: _completeDemoTicket,
              child: Text(
                t(
                  'إنهاء التذكرة (تجريبي)',
                  'Complete Ticket (Demo)',
                ),
              ),
            ),
          ],

          const SizedBox(height: 30),

          Text(
            t('سجل التذاكر', 'Queue History'),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          if (_history.isEmpty)
            Text(
              t('لا توجد تذاكر سابقة', 'No previous tickets'),
              style: theme.textTheme.bodyMedium,
            )
          else
            ..._history.map((ticket) {
              final cancelled = ticket['status'] == 'Cancelled';

              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(
                    cancelled
                        ? Icons.cancel_outlined
                        : Icons.check_circle_outline,
                    color: cancelled
                        ? theme.colorScheme.error
                        : theme.colorScheme.primary,
                  ),
                  title: Text(ticket['number'] as String),
                  subtitle: Text(ticket['department'] as String),
                  trailing: Text(
                    cancelled
                        ? t('ملغاة', 'Cancelled')
                        : t('مكتملة', 'Completed'),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _ticketInfo(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: color.withValues(alpha: 0.8))),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
