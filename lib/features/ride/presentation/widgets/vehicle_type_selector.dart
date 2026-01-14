import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../config/constants/app_colors.dart';
import '../../application/ride_notifier.dart';

class VehicleTypeSelector extends ConsumerWidget {
  const VehicleTypeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedType = ref.watch(rideProvider.select((s) => s.vehicleType));

    final vehicleTypes = [
      {'id': 'standard', 'name': 'Standard', 'icon': Icons.directions_car},
      {'id': 'premium', 'name': 'Premium', 'icon': Icons.local_taxi},
      {'id': 'xl', 'name': 'XL', 'icon': Icons.airport_shuttle},
    ];

    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: vehicleTypes.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final type = vehicleTypes[index];
          final isSelected = type['id'] == selectedType;

          return InkWell(
            onTap: () => ref
                .read(rideProvider.notifier)
                .setVehicleType(type['id'] as String),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 100,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.getCardColor(context)
                    : AppColors.getCardColor(context).withValues(alpha: 0.8),
                border: Border.all(
                  color: isSelected
                      ? AppColors.getBorderColor(context)
                      : AppColors.getBorderColor(
                          context,
                        ).withValues(alpha: 0.5),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    type['icon'] as IconData,
                    color: isSelected
                        ? AppColors.getBorderColor(context)
                        : AppColors.getBorderColor(
                            context,
                          ).withValues(alpha: 0.5),
                    size: 32,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    type['name'] as String,
                    style: TextStyle(
                      color: isSelected
                          ? Theme.of(context).primaryColor
                          : Colors.grey[800],
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
