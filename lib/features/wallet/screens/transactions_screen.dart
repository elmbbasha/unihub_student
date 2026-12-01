
import 'package:flutter/material.dart';

import '../../../app/localization/app_strings.dart';
import '../wallet_store.dart';
import '../widgets/transaction_tile.dart';
import 'transaction_details_screen.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ar = AppStrings.isArabic(context);
    final transactions = WalletStore.instance.transactions;

    return Scaffold(
      appBar: AppBar(
        title: Text(ar ? 'سجل المعاملات' : 'Transactions'),
      ),
      body: transactions.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.receipt_long_outlined,
                    size: 55,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    ar ? 'لا توجد معاملات حتى الآن' : 'No transactions yet',
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: transactions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final transaction = transactions[index];

                return Card(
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
                );
              },
            ),
    );
  }
}
