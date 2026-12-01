
import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/localization/app_strings.dart';
import '../models/wallet_transaction.dart';

class TransactionDetailsScreen extends StatelessWidget {
  final WalletTransaction transaction;

  const TransactionDetailsScreen({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    final ar = AppStrings.isArabic(context);
    final credit = transaction.isCredit;

    String tr(String a, String e) => ar ? a : e;

    return Scaffold(
      appBar: AppBar(
        title: Text(tr('تفاصيل المعاملة', 'Transaction Details')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const SizedBox(height: 15),
          Icon(
            credit
                ? Icons.arrow_circle_down_rounded
                : Icons.arrow_circle_up_rounded,
            size: 75,
            color: credit ? AppColors.teal : Colors.redAccent,
          ),
          const SizedBox(height: 18),
          Center(
            child: Text(
              '${credit ? '+' : '-'}${transaction.amount.toStringAsFixed(2)} EGP',
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              credit
                  ? tr('إضافة رصيد تجريبية', 'Demo Wallet Top Up')
                  : tr('عملية خصم', 'Wallet Payment'),
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          const SizedBox(height: 35),
          _DetailRow(
            title: tr('رقم العملية', 'Transaction ID'),
            value: transaction.id,
          ),
          _DetailRow(
            title: tr('المرجع', 'Reference'),
            value: transaction.reference,
          ),
          _DetailRow(
            title: tr('الوصف', 'Description'),
            value: transaction.description,
          ),
          _DetailRow(
            title: tr('التاريخ', 'Date'),
            value:
                '${transaction.date.day}/${transaction.date.month}/${transaction.date.year}',
          ),
          _DetailRow(
            title: tr('الوقت', 'Time'),
            value:
                '${transaction.date.hour.toString().padLeft(2, '0')}:${transaction.date.minute.toString().padLeft(2, '0')}',
          ),
          _DetailRow(
            title: tr('الحالة', 'Status'),
            value: switch (transaction.status) {
              TransactionStatus.completed => tr('مكتملة', 'Completed'),
              TransactionStatus.pending => tr('قيد الانتظار', 'Pending'),
              TransactionStatus.failed => tr('فشلت', 'Failed'),
            },
          ),
          const SizedBox(height: 25),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    tr(
                      'إصدار إيصال PDF سيتم إضافته لاحقًا',
                      'PDF receipt generation will be added later',
                    ),
                  ),
                ),
              );
            },
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(tr('إيصال PDF', 'PDF Receipt')),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String title;
  final String value;

  const _DetailRow({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
