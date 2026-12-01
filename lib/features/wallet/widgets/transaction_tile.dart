
import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../models/wallet_transaction.dart';

class TransactionTile extends StatelessWidget {
  final WalletTransaction transaction;
  final VoidCallback onTap;

  const TransactionTile({
    super.key,
    required this.transaction,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final credit = transaction.isCredit;

    final statusText = switch (transaction.status) {
      TransactionStatus.completed => 'Completed',
      TransactionStatus.pending => 'Pending',
      TransactionStatus.failed => 'Failed',
    };

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 5,
      ),
      leading: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: credit
              ? AppColors.paleMint
              : const Color(0xFFF1E8D9),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(
          credit
              ? Icons.arrow_downward_rounded
              : Icons.arrow_upward_rounded,
          color: AppColors.deepTeal,
        ),
      ),
      title: Text(
        transaction.title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        '${transaction.date.day}/${transaction.date.month}/${transaction.date.year} • $statusText',
        style: const TextStyle(fontSize: 11),
      ),
      trailing: Text(
        '${credit ? '+' : '-'}${transaction.amount.toStringAsFixed(2)} EGP',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: credit ? AppColors.teal : Colors.redAccent,
        ),
      ),
    );
  }
}
