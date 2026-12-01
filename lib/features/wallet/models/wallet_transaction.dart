
enum TransactionType {
  topUp,
  payment,
}

enum TransactionStatus {
  completed,
  pending,
  failed,
}

class WalletTransaction {
  final String id;
  final String title;
  final String description;
  final double amount;
  final TransactionType type;
  final TransactionStatus status;
  final DateTime date;
  final String reference;

  const WalletTransaction({
    required this.id,
    required this.title,
    required this.description,
    required this.amount,
    required this.type,
    required this.status,
    required this.date,
    required this.reference,
  });

  bool get isCredit => type == TransactionType.topUp;
}
