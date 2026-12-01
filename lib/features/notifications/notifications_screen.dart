
import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String _filter = 'All';

  final List<Map<String, dynamic>> _notifications = [
    {
      'titleAr': 'مرحبًا بك في UniHub',
      'titleEn': 'Welcome to UniHub',
      'bodyAr': 'تابع خدماتك الجامعية وإشعاراتك من مكان واحد.',
      'bodyEn': 'Follow your university services and notifications in one place.',
      'category': 'University Announcements',
      'icon': Icons.campaign_outlined,
      'date': DateTime.now(),
      'read': false,
      'important': true,
    },
    {
      'titleAr': 'خدمات الطباعة',
      'titleEn': 'Printing Services',
      'bodyAr': 'يمكنك تقديم طلب طباعة ملفات PDF من التطبيق.',
      'bodyEn': 'You can submit PDF printing requests through the app.',
      'category': 'Print Requests',
      'icon': Icons.print_outlined,
      'date': DateTime.now().subtract(const Duration(hours: 2)),
      'read': false,
      'important': false,
    },
    {
      'titleAr': 'المحفظة الجامعية',
      'titleEn': 'University Wallet',
      'bodyAr': 'يمكنك متابعة سجل معاملات المحفظة من صفحة Wallet.',
      'bodyEn': 'You can review your wallet transactions from the Wallet page.',
      'category': 'Wallet Transactions',
      'icon': Icons.account_balance_wallet_outlined,
      'date': DateTime.now().subtract(const Duration(days: 1)),
      'read': true,
      'important': false,
    },
  ];

  bool get _isArabic =>
      Localizations.localeOf(context).languageCode == 'ar';

  String t(String ar, String en) => _isArabic ? ar : en;

  int get _unreadCount =>
      _notifications.where((item) => item['read'] == false).length;

  List<Map<String, dynamic>> get _filteredNotifications {
    return _notifications.where((item) {
      if (_filter == 'Unread') return item['read'] == false;
      if (_filter == 'Important') return item['important'] == true;
      return true;
    }).toList()
      ..sort(
        (a, b) => (b['date'] as DateTime)
            .compareTo(a['date'] as DateTime),
      );
  }

  void _markAsRead(Map<String, dynamic> item) {
    setState(() => item['read'] = true);
  }

  void _markAllAsRead() {
    setState(() {
      for (final item in _notifications) {
        item['read'] = true;
      }
    });
  }

  void _toggleImportant(Map<String, dynamic> item) {
    setState(() {
      item['important'] = !(item['important'] as bool);
    });
  }

  void _deleteNotification(Map<String, dynamic> item) {
    setState(() => _notifications.remove(item));
  }

  String _categoryName(String category) {
    switch (category) {
      case 'University Announcements':
        return t('إعلانات الجامعة', 'University Announcements');
      case 'Official Documents':
        return t('المستندات الرسمية', 'Official Documents');
      case 'Print Requests':
        return t('طلبات الطباعة', 'Print Requests');
      case 'Queue Updates':
        return t('تحديثات الدور', 'Queue Updates');
      case 'Wallet Transactions':
        return t('معاملات المحفظة', 'Wallet Transactions');
      default:
        return t('تحديثات UniMind', 'UniMind Updates');
    }
  }

  String _dateText(DateTime date) {
    final difference = DateTime.now().difference(date);

    if (difference.inMinutes < 1) {
      return t('الآن', 'Just now');
    }
    if (difference.inHours < 1) {
      return t(
        'منذ ${difference.inMinutes} دقيقة',
        '${difference.inMinutes} min ago',
      );
    }
    if (difference.inDays < 1) {
      return t(
        'منذ ${difference.inHours} ساعة',
        '${difference.inHours} hr ago',
      );
    }
    return t(
      'منذ ${difference.inDays} يوم',
      '${difference.inDays} days ago',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = _filteredNotifications;

    return Scaffold(
      appBar: AppBar(
        title: Text(t('الإشعارات', 'Notifications')),
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: Text(t('قراءة الكل', 'Read all')),
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.notifications_active_outlined,
                    size: 34,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t('إشعاراتك', 'Your Notifications'),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          t(
                            'لديك $_unreadCount إشعار غير مقروء',
                            'You have $_unreadCount unread notifications',
                          ),
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _filterChip('All', t('الكل', 'All')),
                _filterChip('Unread', t('غير مقروء', 'Unread')),
                _filterChip('Important', t('مهم', 'Important')),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.notifications_none,
                          size: 52,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          t('لا توجد إشعارات هنا',
                            'No notifications here'),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final isRead = item['read'] as bool;
                      final title = _isArabic
                          ? item['titleAr'] as String
                          : item['titleEn'] as String;
                      final body = _isArabic
                          ? item['bodyAr'] as String
                          : item['bodyEn'] as String;

                      return Dismissible(
                        key: ValueKey(item),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: AlignmentDirectional.centerEnd,
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.error,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.delete_outline,
                            color: theme.colorScheme.onError,
                          ),
                        ),
                        onDismissed: (_) => _deleteNotification(item),
                        child: Card(
                          elevation: 0,
                          margin: const EdgeInsets.only(bottom: 10),
                          color: isRead
                              ? theme.colorScheme.surface
                              : theme.colorScheme.primary.withValues(alpha: 0.06),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: BorderSide(
                              color: isRead
                                  ? theme.dividerColor.withValues(alpha: 0.3)
                                  : theme.colorScheme.primary.withValues(alpha: 0.25),
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => _markAsRead(item),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    backgroundColor:
                                        theme.colorScheme.primary.withValues(alpha: 0.1),
                                    child: Icon(
                                      item['icon'] as IconData,
                                      color: theme.colorScheme.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                title,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            if (!isRead)
                                              Container(
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  color: theme.colorScheme.primary,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          body,
                                          style: theme.textTheme.bodySmall,
                                        ),
                                        const SizedBox(height: 9),
                                        Text(
                                          _categoryName(item['category'] as String),
                                          style: TextStyle(
                                            color: theme.colorScheme.primary,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          _dateText(item['date'] as DateTime),
                                          style: theme.textTheme.labelSmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  PopupMenuButton<String>(
                                    onSelected: (value) {
                                      if (value == 'important') {
                                        _toggleImportant(item);
                                      } else if (value == 'read') {
                                        _markAsRead(item);
                                      } else if (value == 'delete') {
                                        _deleteNotification(item);
                                      }
                                    },
                                    itemBuilder: (_) => [
                                      PopupMenuItem(
                                        value: 'important',
                                        child: Text(
                                          item['important'] == true
                                              ? t('إزالة من المهم', 'Remove important')
                                              : t('تحديد كمهم', 'Mark important'),
                                        ),
                                      ),
                                      PopupMenuItem(
                                        value: 'read',
                                        child: Text(t('تحديد كمقروء', 'Mark as read')),
                                      ),
                                      PopupMenuItem(
                                        value: 'delete',
                                        child: Text(t('حذف', 'Delete')),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String value, String label) {
    final selected = _filter == value;

    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => setState(() => _filter = value),
      ),
    );
  }
}
