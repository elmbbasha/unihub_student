
import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/localization/app_strings.dart';

class BalanceCard extends StatelessWidget {
  final double balance;
  final VoidCallback onTopUp;

  const BalanceCard({
    super.key,
    required this.balance,
    required this.onTopUp,
  });

  @override
  Widget build(BuildContext context) {
    final ar = AppStrings.isArabic(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.deepTeal, AppColors.teal],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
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
              const SizedBox(width: 9),
              Text(
                ar ? 'الرصيد المتاح' : 'Available Balance',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            '${balance.toStringAsFixed(2)} EGP',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 31,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 43,
            child: ElevatedButton.icon(
              onPressed: onTopUp,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.deepTeal,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              icon: const Icon(Icons.add),
              label: Text(ar ? 'شحن المحفظة' : 'Top Up Wallet'),
            ),
          ),
        ],
      ),
    );
  }
}
