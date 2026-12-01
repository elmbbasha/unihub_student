
import 'package:flutter/material.dart';

class OfficialDocumentsScreen extends StatefulWidget {
  const OfficialDocumentsScreen({super.key});

  @override
  State<OfficialDocumentsScreen> createState() =>
      _OfficialDocumentsScreenState();
}

class _OfficialDocumentsScreenState
    extends State<OfficialDocumentsScreen> {
  String? _selectedDocument;
  final TextEditingController _purposeController =
      TextEditingController();

  final List<Map<String, dynamic>> _requests = [];

  bool get _isArabic =>
      Localizations.localeOf(context).languageCode == 'ar';

  String t(String ar, String en) => _isArabic ? ar : en;

  final List<Map<String, dynamic>> _documents = [
    {
      'id': 'enrollment',
      'titleAr': 'شهادة قيد',
      'titleEn': 'Enrollment Certificate',
      'descAr': 'إثبات أنك طالب مقيد بالجامعة',
      'descEn': 'Proof of your university enrollment',
      'icon': Icons.school_outlined,
      'color': const Color(0xFF397C78),
      'instant': false,
    },
    {
      'id': 'transcript',
      'titleAr': 'بيان درجات',
      'titleEn': 'Academic Transcript',
      'descAr': 'عرض درجاتك ونتائجك الدراسية',
      'descEn': 'Your academic grades and results',
      'icon': Icons.menu_book_outlined,
      'color': const Color(0xFF59799A),
      'instant': false,
    },
    {
      'id': 'exam',
      'titleAr': 'جدول الامتحانات',
      'titleEn': 'Exam Schedule',
      'descAr': 'الحصول على جدول الامتحانات',
      'descEn': 'Get your examination schedule',
      'icon': Icons.calendar_month_outlined,
      'color': const Color(0xFF9B8054),
      'instant': true,
    },
    {
      'id': 'card',
      'titleAr': 'كارنيه الجامعة',
      'titleEn': 'University ID Card',
      'descAr': 'طلب كارنيه جديد أو بدل فاقد',
      'descEn': 'Request a new or replacement ID card',
      'icon': Icons.badge_outlined,
      'color': const Color(0xFF776A9A),
      'instant': false,
    },
  ];

  @override
  void dispose() {
    _purposeController.dispose();
    super.dispose();
  }

  void _showRequestDialog(Map<String, dynamic> document) {
    _selectedDocument = document['id'] as String;
    _purposeController.clear();

    String cardType = 'New';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, updateDialog) {
            final isCard = document['id'] == 'card';

            return AlertDialog(
              title: Text(
                _isArabic
                    ? document['titleAr']
                    : document['titleEn'],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isCard) ...[
                      Text(
                        t('نوع الطلب', 'Request type'),
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: cardType,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          DropdownMenuItem(
                            value: 'New',
                            child: Text(t('كارنيه جديد', 'New card')),
                          ),
                          DropdownMenuItem(
                            value: 'Replacement',
                            child: Text(
                              t('بدل فاقد', 'Replacement card'),
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            updateDialog(() => cardType = value);
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                    ],
                    Text(
                      t('الغرض من المستند (اختياري)',
                        'Document purpose (optional)'),
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _purposeController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText: t(
                          'مثال: تقديم لجهة خارجية',
                          'Example: External application',
                        ),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      t(
                        'الرسوم ومدة الإصدار تحددهما الجامعة، وقد يحتاج الطلب إلى اعتماد.',
                        'Fees and processing time are determined by the university. Approval may be required.',
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(t('إلغاء', 'Cancel')),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    _createRequest(
                      document,
                      cardType: cardType,
                    );
                  },
                  child: Text(t('تقديم الطلب', 'Submit request')),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _createRequest(
    Map<String, dynamic> document, {
    required String cardType,
  }) {
    final requestId =
        'DOC-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    final request = {
      'id': requestId,
      'document': document,
      'purpose': _purposeController.text.trim(),
      'cardType': cardType,
      'status': document['instant'] == true
          ? 'Ready'
          : 'Pending',
      'date': DateTime.now(),
    };

    setState(() {
      _requests.insert(0, request);
    });

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.check_circle_outline,
          color: Color(0xFF397C78),
          size: 44,
        ),
        title: Text(t('تم تسجيل الطلب', 'Request created')),
        content: Text(
          t(
            'رقم الطلب: $requestId\nهذا طلب تجريبي محفوظ داخل التطبيق فقط. لم يتم إرساله للجامعة أو دفع أي رسوم.',
            'Request number: $requestId\nThis is a demo request saved only in the app. It has not been sent to the university and no fees were charged.',
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(t('حسنًا', 'Done')),
          ),
        ],
      ),
    );
  }

  String _statusText(String status) {
    switch (status) {
      case 'Ready':
        return t('جاهز', 'Ready');
      case 'Pending':
        return t('قيد المراجعة', 'Under Review');
      default:
        return t('غير معروف', 'Unknown');
    }
  }

  Color _statusColor(String status) {
    return status == 'Ready'
        ? const Color(0xFF397C78)
        : const Color(0xFFB28A48);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t('المستندات الرسمية', 'Official Documents')),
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
                  Icons.description_outlined,
                  size: 38,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t('خدماتك الجامعية', 'Your University Documents'),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        t(
                          'اطلب مستنداتك وتابع حالة الطلب من مكان واحد.',
                          'Request your documents and track their status in one place.',
                        ),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),

          Text(
            t('اختر المستند المطلوب', 'Choose a document'),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          ..._documents.map((document) {
            final title = _isArabic
                ? document['titleAr']
                : document['titleEn'];

            final description = _isArabic
                ? document['descAr']
                : document['descEn'];

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: theme.dividerColor.withValues(alpha: 0.3),
                ),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: (document['color'] as Color)
                        .withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    document['icon'] as IconData,
                    color: document['color'] as Color,
                    size: 27,
                  ),
                ),
                title: Text(
                  title as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(description as String),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => _showRequestDialog(document),
              ),
            );
          }),

          const SizedBox(height: 22),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                t('طلباتي', 'My Requests'),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${_requests.length}',
                style: TextStyle(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          if (_requests.isEmpty)
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.folder_open_outlined,
                    size: 40,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    t('لا توجد طلبات حتى الآن',
                      'No requests yet'),
                  ),
                ],
              ),
            )
          else
            ..._requests.map((request) {
              final document =
                  request['document'] as Map<String, dynamic>;
              final status = request['status'] as String;

              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(
                    _isArabic
                        ? document['titleAr'] as String
                        : document['titleEn'] as String,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(request['id'] as String),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _statusText(status),
                        style: TextStyle(
                          color: _statusColor(status),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        status == 'Ready'
                            ? t('تجريبي', 'Demo')
                            : t('تجريبي', 'Demo'),
                        style: theme.textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
