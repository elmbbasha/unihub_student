
import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/localization/app_strings.dart';
import '../wallet_store.dart';

class PaymentScreen extends StatefulWidget {
  final double amount;

  const PaymentScreen({
    super.key,
    required this.amount,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedMethod = 'Bank Card';
  bool processing = false;

  @override
  Widget build(BuildContext context) {
    final ar = AppStrings.isArabic(context);
    String tr(String a, String e) => ar ? a : e;

    final methods = [
      ('Bank Card', tr('بطاقة بنكية', 'Bank Card'), Icons.credit_card),
      ('Vodafone Cash', 'Vodafone Cash', Icons.phone_android),
      ('InstaPay', 'InstaPay', Icons.account_balance),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(tr('طريقة الدفع', 'Payment Method')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppColors.deepTeal,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr('المبلغ المطلوب', 'Amount to Pay'),
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                Text(
                  '${widget.amount.toStringAsFixed(2)} EGP',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          Text(
            tr('اختر وسيلة الدفع', 'Select Payment Method'),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),

          ...methods.map((method) {
            final selected = selectedMethod == method.$1;

            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              color: selected
                  ? AppColors.paleMint
                  : Theme.of(context).cardColor,
              child: RadioListTile<String>(
                value: method.$1,
                groupValue: selectedMethod,
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedMethod = value);
                  }
                },
                secondary: Icon(
                  method.$3,
                  color: AppColors.deepTeal,
                ),
                title: Text(
                  method.$2,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                activeColor: AppColors.deepTeal,
              ),
            );
          }),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.paleMint.withOpacity(0.6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              tr(
                'وضع تجريبي: لن يتم خصم أي أموال حقيقية أو التواصل مع مزود دفع.',
                'Demo mode: no real money will be charged and no payment provider will be contacted.',
              ),
              style: const TextStyle(fontSize: 12),
            ),
          ),

          const SizedBox(height: 25),

          ElevatedButton(
            onPressed: processing ? null : _confirmPayment,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 54),
              backgroundColor: AppColors.deepTeal,
              foregroundColor: Colors.white,
            ),
            child: processing
                ? const CircularProgressIndicator(color: Colors.white)
                : Text(tr('تأكيد الشحن التجريبي', 'Confirm Demo Top Up')),
          ),
        ],
      ),
    );
  }

  void _confirmPayment() {
    setState(() => processing = true);

    WalletStore.instance.addTopUp(
      widget.amount,
      selectedMethod,
    );

    setState(() => processing = false);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        final ar = AppStrings.isArabic(context);

        return AlertDialog(
          icon: const Icon(
            Icons.check_circle_rounded,
            color: AppColors.teal,
            size: 55,
          ),
          title: Text(
            ar ? 'تمت العملية التجريبية' : 'Demo Transaction Completed',
          ),
          content: Text(
            ar
                ? 'تم تحديث رصيد المحفظة التجريبي بنجاح.'
                : 'Your demo wallet balance has been updated.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: Text(ar ? 'العودة للمحفظة' : 'Back to Wallet'),
            ),
          ],
        );
      },
    );
  }
}
