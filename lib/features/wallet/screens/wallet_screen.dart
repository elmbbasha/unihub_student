
import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/localization/app_strings.dart';
import '../wallet_store.dart';
import '../widgets/balance_card.dart';
import '../widgets/transaction_tile.dart';
import 'top_up_screen.dart';
import 'transactions_screen.dart';
import 'transaction_details_screen.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final store = WalletStore.instance;

  @override
  void initState() {
    super.initState();
    store.addListener(_refresh);
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    store.removeListener(_refresh);
    super.dispose();
  }

  Future<void> _openTopUp() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TopUpScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ar = AppStrings.isArabic(context);
    String tr(String a, String e) => ar ? a : e;

    final transactions = store.transactions;

    return Scaffold(
      appBar: AppBar(
        title: Text(tr('المحفظة', 'My Wallet')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          BalanceCard(
            balance: store.balance,
            onTopUp: _openTopUp,
          ),
          const SizedBox(height: 25),

          Text(
            tr('الخدمات المالية', 'Wallet Actions'),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _ActionCard(
                  icon: Icons.add_card_rounded,
                  title: tr('شحن الرصيد', 'Top Up'),
                  onTap: _openTopUp,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ActionCard(
                  icon: Icons.receipt_long_outlined,
                  title: tr('المعاملات', 'Transactions'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TransactionsScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          Row(
            children: [
              Expanded(
                child: Text(
                  tr('آخر المعاملات', 'Recent Transactions'),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const TransactionsScreen(),
                    ),
                  );
                },
                child: Text(tr('عرض الكل', 'View All')),
              ),
            ],
          ),

          const SizedBox(height: 8),

          if (transactions.isEmpty)
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.darkSurface
                    : Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.receipt_long_outlined,
                    size: 42,
                    color: AppColors.softGreen,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    tr('لا توجد معاملات حتى الآن', 'No transactions yet'),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            )
          else
            ...transactions.take(4).map(
              (transaction) => Card(
                elevation: 0,
                child: TransactionTile(
                  transaction: transaction,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TransactionDetailsScreen(
                          transaction: transaction,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(17),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.darkSurface
              : Colors.white,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          children: [
            Icon(icon, size: 29, color: AppColors.teal),
            const SizedBox(height: 9),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
