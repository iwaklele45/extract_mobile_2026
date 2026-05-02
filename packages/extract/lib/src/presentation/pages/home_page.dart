import 'package:core_ui/src/themes/app_colors.dart';
import 'package:flutter/material.dart';

import '../widgets/balance_section.dart';
import '../widgets/billings_list.dart';
import '../widgets/custom_bottom_nav_bar.dart';
// import '../widgets/quick_transfer_list.dart';
import '../widgets/transaction_history_list.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 24.0,
                right: 24.0,
                top: 24.0,
                bottom: 120, // Space for floating nav bar
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 20,
                            backgroundImage: NetworkImage(
                              'https://i.pravatar.cc/150?img=11',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Welcome back!',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Rafi Putra',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: AppColors.cardBackground,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.notifications_none,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Positioned(
                            right: 2,
                            top: -3,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: AppColors.danger,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.background,
                                  width: 2,
                                ),
                              ),
                              child: const Text(
                                '3',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Balance Section
                  const BalanceSection(),
                  const SizedBox(height: 32),

                  // Quick Transfer
                  // const QuickTransferList(),
                  // const SizedBox(height: 32),

                  // Billings
                  const BillingsList(),
                  const SizedBox(height: 32),

                  // Latest Transactions
                  const Expanded(child: TransactionHistoryList()),
                ],
              ),
            ),

            // Floating Bottom Navigation Bar
            const Positioned(
              bottom: 0,
              left: 25,
              right: 25,
              child: Center(child: CustomBottomNavBar()),
            ),
          ],
        ),
      ),
    );
  }
}
