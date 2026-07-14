import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/farm.dart';

class FarmListTile extends StatelessWidget {
  final Farm farm;
  final VoidCallback onTap;

  const FarmListTile({super.key, required this.farm, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isVerified = farm.verified == true;
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: AppColors.primaryTeal.withValues(alpha: 0.1),
          child: const Icon(Icons.agriculture, color: AppColors.primaryTeal),
        ),
        title: Text(
          farm.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text('${farm.village}, ${farm.district}'),
        trailing: Chip(
          label: Text(
            farm.verified == null
                ? 'Unknown'
                : (isVerified ? 'Verified' : 'Unverified'),
            style: TextStyle(
              fontSize: 11,
              color: isVerified ? Colors.white : AppColors.textSecondary,
            ),
          ),
          backgroundColor:
              isVerified ? AppColors.success : AppColors.chipUnverified,
          padding: EdgeInsets.zero,
          visualDensity: VisualDensity.compact,
        ),
      ),
    );
  }
}
