import 'package:core_ui/src/themes/app_colors.dart';
import 'package:flutter/material.dart';

class TransactionHistoryList extends StatelessWidget {
  const TransactionHistoryList({super.key});

  final List<Map<String, dynamic>> _transactions = const [
    {
      'title': 'Withdraw from ATM',
      'status': 'Completed',
      'amount': '-\$10.33',
      'time': '22:11',
      'icon': Icons.atm,
      'isNegative': true,
    },
    {
      'title': 'Send to Josh',
      'status': 'Completed',
      'amount': '-\$15.12',
      'time': '19:21',
      'icon': Icons.account_balance_wallet,
      'isNegative': true,
    },
    {
      'title': 'Tax payment',
      'status': 'Completed',
      'amount': '-\$28.57',
      'time': '15:53',
      'icon': Icons.description,
      'isNegative': true,
    },

    {
      'title': 'Salary Deposit',
      'status': 'Completed',
      'amount': '+\$3,400.00',
      'time': '09:00',
      'icon': Icons.work,
      'isNegative': false,
    },
    {
      'title': 'Grocery Store',
      'status': 'Completed',
      'amount': '-\$120.45',
      'time': '14:20',
      'icon': Icons.shopping_cart,
      'isNegative': true,
    },
    {
      'title': 'Netflix Subscription',
      'status': 'Completed',
      'amount': '-\$15.99',
      'time': '10:00',
      'icon': Icons.movie,
      'isNegative': true,
    },
    {
      'title': 'Refund from Amazon',
      'status': 'Completed',
      'amount': '+\$45.00',
      'time': '11:30',
      'icon': Icons.shopping_bag,
      'isNegative': false,
    },
    {
      'title': 'Coffee Shop',
      'status': 'Completed',
      'amount': '-\$5.50',
      'time': '08:45',
      'icon': Icons.local_cafe,
      'isNegative': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Latest transactions',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'See more',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: _transactions.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final tx = _transactions[index];
              return Row(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: AppColors.cardBackground,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          tx['icon'] as IconData,
                          color: AppColors.textPrimary,
                          size: 20,
                        ),
                      ),
                      if (tx['isNegative'] == true)
                        Container(
                          decoration: const BoxDecoration(
                            color: AppColors.cardBackground,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_circle_down,
                            color: AppColors.danger,
                            size: 16,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tx['title'] as String,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          tx['status'] as String,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        tx['amount'] as String,
                        style: TextStyle(
                          color: tx['isNegative'] == true
                              ? AppColors.danger
                              : AppColors.success,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        tx['time'] as String,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
