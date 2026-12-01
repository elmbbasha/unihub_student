
import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/localization/app_strings.dart';
import 'payment_screen.dart';

class TopUpScreen extends StatefulWidget {
  const TopUpScreen({super.key});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  final customController = TextEditingController();

  final amounts = [50, 100, 200, 500];

  int? selectedAmount;
  bool customAmountSelected = false;

  @override
  void dispose() {
    customController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ar = AppStrings.isArabic(context);
    String tr(String a, String e) => ar ? a : e;

    return Scaffold(
      appBar: AppBar(
        title: Text(tr('شحن المحفظة', 'Top Up Wallet')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            tr('اختر مبلغ الشحن', 'Choose Top Up Amount'),
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            tr(
              'حدد المبلغ المناسب لك لإضافته إلى المحفظة.',
              'Select the amount you want to add to your wallet.',
            ),
            style: const TextStyle(fontSize: 13),
          ),
          const SizedBox(height: 25),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: amounts.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.2,
            ),
            itemBuilder: (context, index) {
              final amount = amounts[index];
              final selected = selectedAmount == amount &&
                  !customAmountSelected;

              return InkWell(
                onTap: () {
                  setState(() {
                    selectedAmount = amount;
                    customAmountSelected = false;
                  });
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.deepTeal
                        : Theme.of(context).brightness == Brightness.dark
                            ? AppColors.darkSurface
                            : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: selected
                          ? AppColors.deepTeal
                          : AppColors.softGreen.withOpacity(0.35),
                    ),
                  ),
                  child: Text(
                    '$amount EGP',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: selected ? Colors.white : null,
                    ),
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 25),

          Text(
            tr('أو أدخل مبلغًا مخصصًا', 'Or Enter Custom Amount'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),

          TextField(
            controller: customController,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
            decoration: InputDecoration(
              hintText: tr('المبلغ بالجنيه المصري', 'Amount in EGP'),
              prefixIcon: const Icon(Icons.payments_outlined),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (_) {
              setState(() {
                customAmountSelected = true;
                selectedAmount = null;
              });
            },
          ),

          const SizedBox(height: 28),

          ElevatedButton(
            onPressed: () {
              final custom = double.tryParse(customController.text.trim());
              final amount = customAmountSelected
                  ? custom
                  : selectedAmount?.toDouble();

              if (amount == null || amount <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      tr('اختر مبلغًا صحيحًا أولًا', 'Choose a valid amount first'),
                    ),
                  ),
                );
                return;
              }

              if (amount > 10000) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      tr('الحد التجريبي للشحن هو 10000 جنيه', 'Demo top-up limit is 10000 EGP'),
                    ),
                  ),
                );
                return;
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PaymentScreen(amount: amount),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 54),
              backgroundColor: AppColors.deepTeal,
              foregroundColor: Colors.white,
            ),
            child: Text(tr('متابعة', 'Continue')),
          ),
        ],
      ),
    );
  }
}
