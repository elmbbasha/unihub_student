import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/localization/app_strings.dart';
import 'home_screen.dart';
import '../wallet/screens/wallet_screen.dart';
import '../unimind/screens/unimind_screen.dart';
import '../notifications/notifications_screen.dart';
import '../profile/screens/profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ar = AppStrings.isArabic(context);

    String tr(String a, String e) => ar ? a : e;

    final pages = [
      HomeScreen(
        onWalletTap: () {
          setState(() => selectedIndex = 1);
        },
      ),
      const WalletScreen(),
      const UniMindScreen(),
      const NotificationsScreen(),
      const ProfileScreen(),
      
    ];

    final labels = [
      tr('الرئيسية', 'Home'),
      tr('المحفظة', 'Wallet'),
      'UniMind',
      tr('الإشعارات', 'Alerts'),
      tr('حسابي', 'Profile'),
    ];

    final icons = [
      Icons.home_outlined,
      Icons.account_balance_wallet_outlined,
      Icons.auto_awesome_outlined,
      Icons.notifications_none_rounded,
      Icons.person_outline_rounded,
    ];

    final activeIcons = [
      Icons.home_rounded,
      Icons.account_balance_wallet_rounded,
      Icons.auto_awesome_rounded,
      Icons.notifications_rounded,
      Icons.person_rounded,
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.darkSurface
              : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 7,
            ),
            child: Row(
              children: List.generate(5, (index) {
                final selected = selectedIndex == index;

                return Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      setState(() => selectedIndex = index);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            selected ? activeIcons[index] : icons[index],
                            color: selected
                                ? AppColors.teal
                                : Colors.grey,
                            size: 23,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            labels[index],
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: selected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: selected
                                  ? AppColors.teal
                                  : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _PlaceholderPage({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: AppColors.paleMint,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Icon(
                  icon,
                  color: AppColors.deepTeal,
                  size: 42,
                ),
              ),
              const SizedBox(height: 22),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
