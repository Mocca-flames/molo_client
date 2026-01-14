import 'package:flutter/material.dart';
import 'package:molo_client/config/constants/app_colors.dart';

class LocationRow extends StatelessWidget {
  final bool isPickup;
  final String address;

  const LocationRow({
    super.key,
    required this.isPickup,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Custom Icon design
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isPickup
                ? AppColors.secondary.withValues(alpha: 0.15)
                : AppColors.primary.withValues(alpha: 0.15),
            shape: BoxShape.circle,
            border: Border.all(
              color: isPickup ? AppColors.secondary : AppColors.primary,
              width: 2,
            ),
          ),
          child: Center(
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: isPickup ? AppColors.secondary : AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isPickup ? 'Pick Up' : 'Drop Off',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                address,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.textLight,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}