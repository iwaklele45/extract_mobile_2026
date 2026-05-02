import 'package:core_ui/src/themes/app_colors.dart';
import 'package:flutter/material.dart';

class QuickTransferList extends StatelessWidget {
  const QuickTransferList({super.key});

  final List<Map<String, String>> _users = const [
    {'name': 'Daniel', 'image': 'https://i.pravatar.cc/150?img=12'},
    {'name': 'Adam', 'image': 'https://i.pravatar.cc/150?img=13'},
    {'name': 'Bianca', 'image': 'https://i.pravatar.cc/150?img=1'},
    {'name': 'Sarah', 'image': 'https://i.pravatar.cc/150?img=2'},
    {'name': 'Jake', 'image': 'https://i.pravatar.cc/150?img=14'},
    {'name': 'Oliver', 'image': 'https://i.pravatar.cc/150?img=15'},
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
              'Quick transfer',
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
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _users.length,
            separatorBuilder: (context, index) => const SizedBox(width: 20),
            itemBuilder: (context, index) {
              return Column(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage(_users[index]['image']!),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _users[index]['name']!,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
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
