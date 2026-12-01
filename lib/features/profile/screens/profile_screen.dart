
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _studentName = 'UniHub Student';
  String _email = 'student@university.edu';
  String _phone = '01000000000';

  final String _universityId = 'UNI-2026-0001';
  final String _college = 'Faculty of Computing';
  final String _department = 'Information Technology';
  final String _academicYear = 'Second Year';

  bool _notificationsEnabled = true;

  bool get _isArabic =>
      Localizations.localeOf(context).languageCode == 'ar';

  String t(String ar, String en) => _isArabic ? ar : en;

  void _editProfile() {
    final nameController = TextEditingController(text: _studentName);
    final emailController = TextEditingController(text: _email);
    final phoneController = TextEditingController(text: _phone);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(t('تعديل البيانات الشخصية', 'Edit Profile')),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: t('الاسم', 'Full Name'),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: t('البريد الإلكتروني', 'Email'),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: t('رقم الهاتف', 'Phone Number'),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                t(
                  'الرقم الجامعي والبيانات الأكاديمية لا يمكن تعديلها من هذه الشاشة. يمكن تقديم طلب تصحيح عند ربط النظام بالجامعة.',
                  'University ID and academic details cannot be edited here. Correction requests will be available after university integration.',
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
              if (nameController.text.trim().isEmpty ||
                  emailController.text.trim().isEmpty ||
                  phoneController.text.trim().isEmpty) {
                return;
              }

              setState(() {
                _studentName = nameController.text.trim();
                _email = emailController.text.trim();
                _phone = phoneController.text.trim();
              });

              Navigator.pop(dialogContext);
            },
            child: Text(t('حفظ', 'Save')),
          ),
        ],
      ),
    );
  }

  void _showDigitalId() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  t('بطاقة الجامعة الرقمية', 'Digital University ID'),
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.school,
                        color: theme.colorScheme.onPrimary,
                        size: 36,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'UniHub',
                        style: TextStyle(
                          color: theme.colorScheme.onPrimary,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 18),
                      CircleAvatar(
                        radius: 35,
                        backgroundColor: theme.colorScheme.onPrimary,
                        child: Icon(
                          Icons.person,
                          size: 42,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _studentName,
                        style: TextStyle(
                          color: theme.colorScheme.onPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _universityId,
                        style: TextStyle(
                          color: theme.colorScheme.onPrimary,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: QrImageView(
                          data: 'UNIHUB-DEMO-ID:$_universityId',
                          version: QrVersions.auto,
                          size: 155,
                          backgroundColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        t(
                          'رمز تجريبي - غير صالح للتحقق الرسمي',
                          'Demo QR - Not valid for official verification',
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: theme.colorScheme.onPrimary.withValues(
                            alpha: 0.8,
                          ),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  t(
                    'سيتم استبدال الرمز التجريبي برمز آمن متغير ومحدود الصلاحية عند ربط النظام.',
                    'The demo code will be replaced with a secure, rotating, time-limited code after backend integration.',
                  ),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showInformation(String title, String message) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(t('إغلاق', 'Close')),
          ),
        ],
      ),
    );
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.logout, size: 34),
        title: Text(t('تسجيل الخروج', 'Log Out')),
        content: Text(
          t(
            'سيتم تفعيل تسجيل الخروج الفعلي عند ربط نظام تسجيل الدخول وإدارة الجلسات.',
            'Actual sign out will be enabled when authentication and session management are connected.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(t('إلغاء', 'Cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(t('حسنًا', 'OK')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t('الملف الشخصي', 'My Profile')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 42,
                  backgroundColor: theme.colorScheme.onPrimary,
                  child: Icon(
                    Icons.person,
                    size: 48,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  _studentName,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  _universityId,
                  style: TextStyle(
                    color: theme.colorScheme.onPrimary.withValues(
                      alpha: 0.85,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  _college,
                  style: TextStyle(
                    color: theme.colorScheme.onPrimary.withValues(
                      alpha: 0.85,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    t('حساب تجريبي', 'Demo Account'),
                    style: TextStyle(
                      color: theme.colorScheme.onPrimary,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          OutlinedButton.icon(
            onPressed: _editProfile,
            icon: const Icon(Icons.edit_outlined),
            label: Text(t('تعديل الملف الشخصي', 'Edit Profile')),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
            ),
          ),

          const SizedBox(height: 12),

          Card(
            elevation: 0,
            child: ListTile(
              leading: Icon(
                Icons.qr_code_2,
                color: theme.colorScheme.primary,
                size: 30,
              ),
              title: Text(
                t('بطاقة الجامعة الرقمية', 'Digital University ID'),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                t('عرض البطاقة ورمز QR', 'View your card and QR code'),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: _showDigitalId,
            ),
          ),

          const SizedBox(height: 22),

          _sectionTitle(
            t('المعلومات الشخصية', 'Personal Information'),
            theme,
          ),
          _infoTile(Icons.email_outlined, t('البريد الإلكتروني', 'Email'), _email),
          _infoTile(Icons.phone_outlined, t('رقم الهاتف', 'Phone'), _phone),
          _infoTile(Icons.school_outlined, t('القسم', 'Department'), _department),
          _infoTile(Icons.calendar_today_outlined, t('الفرقة الدراسية', 'Academic Year'), _academicYear),

          const SizedBox(height: 20),

          _sectionTitle(
            t('الخدمات الجامعية', 'University Services'),
            theme,
          ),
          _actionTile(
            Icons.description_outlined,
            t('مستنداتي', 'My Documents'),
            () => _showInformation(
              t('مستنداتي', 'My Documents'),
              t(
                'سيتم ربط سجل المستندات بطلباتك المحفوظة في حسابك.',
                'Your document history will be connected to your saved account requests.',
              ),
            ),
          ),
          _actionTile(
            Icons.print_outlined,
            t('طلبات الطباعة', 'My Print Requests'),
            () => _showInformation(
              t('طلبات الطباعة', 'My Print Requests'),
              t(
                'سيظهر سجل الطباعة بعد ربط قاعدة البيانات.',
                'Your print history will appear after database integration.',
              ),
            ),
          ),
          _actionTile(
            Icons.account_balance_wallet_outlined,
            t('معاملات المحفظة', 'Wallet Transactions'),
            () => _showInformation(
              t('معاملات المحفظة', 'Wallet Transactions'),
              t(
                'يمكنك متابعة المعاملات من تبويب Wallet.',
                'You can view transactions from the Wallet tab.',
              ),
            ),
          ),
          _actionTile(
            Icons.confirmation_number_outlined,
            t('سجل حجز الدور', 'Queue History'),
            () => _showInformation(
              t('سجل حجز الدور', 'Queue History'),
              t(
                'سيتم ربط سجل التذاكر بحسابك عند تفعيل الخادم.',
                'Your ticket history will be connected to your account when the server is enabled.',
              ),
            ),
          ),

          const SizedBox(height: 20),

          _sectionTitle(
            t('إعدادات الحساب', 'Account Settings'),
            theme,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.notifications_outlined),
            title: Text(t('الإشعارات', 'Notifications')),
            subtitle: Text(
              t('تفعيل إشعارات التطبيق', 'Enable app notifications'),
            ),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() => _notificationsEnabled = value);
            },
          ),
          _actionTile(
            Icons.language,
            t('اللغة', 'Language'),
            () => _showInformation(
              t('اللغة', 'Language'),
              t(
                'تغيير اللغة من إعدادات التطبيق العامة سيتم تفعيله عند ربط إعدادات التطبيق.',
                'Changing the app language globally will be enabled through the app settings integration.',
              ),
            ),
          ),
          _actionTile(
            Icons.palette_outlined,
            t('المظهر', 'Appearance'),
            () => _showInformation(
              t('المظهر', 'Appearance'),
              t(
                'الوضع الفاتح والداكن سيتم التحكم فيهما من إعدادات التطبيق العامة.',
                'Light and dark modes will be controlled through the global app settings.',
              ),
            ),
          ),
          _actionTile(
            Icons.lock_outline,
            t('الخصوصية والأمان', 'Privacy & Security'),
            () => _showInformation(
              t('الخصوصية والأمان', 'Privacy & Security'),
              t(
                'إدارة كلمة المرور والتحقق من الحساب ستتوفر بعد ربط نظام المصادقة.',
                'Password management and account verification will be available after authentication integration.',
              ),
            ),
          ),

          const SizedBox(height: 20),

          _sectionTitle(
            t('الدعم والمعلومات', 'Support & Information'),
            theme,
          ),
          _actionTile(
            Icons.help_outline,
            t('المساعدة والدعم', 'Help & Support'),
            () => _showInformation(
              t('المساعدة والدعم', 'Help & Support'),
              t(
                'سيتم إضافة قنوات التواصل مع دعم الجامعة لاحقًا.',
                'University support contact channels will be added later.',
              ),
            ),
          ),
          _actionTile(
            Icons.info_outline,
            t('عن UniHub', 'About UniHub'),
            () => _showInformation(
              t('عن UniHub', 'About UniHub'),
              t(
                'UniHub - تطبيق موحد لخدمات الطالب الجامعية.',
                'UniHub - A unified application for university student services.',
              ),
            ),
          ),

          const SizedBox(height: 18),

          OutlinedButton.icon(
            onPressed: _confirmLogout,
            icon: const Icon(Icons.logout),
            label: Text(t('تسجيل الخروج', 'Log Out')),
            style: OutlinedButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
              minimumSize: const Size(double.infinity, 50),
            ),
          ),

          const SizedBox(height: 20),
          Center(
            child: Text(
              'UniHub • Student App',
              style: theme.textTheme.labelSmall,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String title, String value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(value),
    );
  }

  Widget _actionTile(
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
