import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:molo_client/features/google_maps/domain/models/map_location.dart';
import 'package:molo_client/config/constants/app_colors.dart';
import 'package:molo_client/features/ride/presentation/bottom_sheet/widgets/location_row.dart';

class RouteInfoCard extends ConsumerWidget {
  final MapLocation pickupLocation;
  final MapLocation dropoffLocation;

  const RouteInfoCard({
    super.key,
    required this.pickupLocation,
    required this.dropoffLocation,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          LocationRow(
            isPickup: true,
            address: pickupLocation.address ?? 'Pickup location',
          ),
          Padding(
            padding: const EdgeInsets.only(left: 11),
            child: Container(
              height: 24,
              width: 2,
              decoration: BoxDecoration(
                color: AppColors.borderLight,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
          LocationRow(
            isPickup: false,
            address: dropoffLocation.address ?? 'Drop-off location',
          ),
        ],
      ),
    );
  }
}