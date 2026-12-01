
import 'package:flutter/foundation.dart';

import 'models/wallet_transaction.dart';

class WalletStore extends ChangeNotifier {
  WalletStore._();

  static final WalletStore instance = WalletStore._();

  double _balance = 0;

  double get balance => _balance;

  final List<WalletTransaction> _transactions = [];

  List<WalletTransaction> get transactions =>
      List.unmodifiable(_transactions);

  void addTopUp(double amount, String method) {
    _balance += amount;

    _transactions.insert(
      0,
      WalletTransaction(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: 'Wallet Top Up',
        description: 'Demo top-up using $method',
        amount: amount,
        type: TransactionType.topUp,
        status: TransactionStatus.completed,
        date: DateTime.now(),
        reference: 'DEMO-${DateTime.now().millisecondsSinceEpoch}',
      ),
    );

    notifyListeners();
  }
}
