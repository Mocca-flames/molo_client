import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../config/constants/app_colors.dart';
import 'package:molo_client/delivery/order/domain/models/service_type.dart';
import 'package:molo_client/features/current_location/domain/models/pickup_location_model.dart';
import 'package:molo_client/features/google_maps/application/map_service.dart';
import '../../../ride/presentation/ride_screen.dart';
import 'grid_item_card.dart';

class MainGrid extends ConsumerWidget {
  const MainGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userLocation = ref.watch(mapServiceProvider).getUserLocation();
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      childAspectRatio: 1,
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        GridItemCard(
          label: "Patient Transport",
          icon: Icons.local_hospital_rounded,
          accent: AppColors.healthBlue,
          onTap: () {
            _navigateToRideOrderScreen(
              context,
              ServiceType.patientTransport,
              userLocation,
            );
          },
        ),
        GridItemCard(
          label: "Ride",
          icon: Icons.directions_car_filled_rounded,
          accent: AppColors.rideOrange,
          onTap: () {
            _navigateToRideOrderScreen(
              context,
              ServiceType.rideHailing,
              userLocation,
            );
          },
        ),
        GridItemCard(
          label: "Parcels",
          icon: Icons.inventory_2_rounded,
          accent: AppColors.parcelYellow,
          onTap: () {
            _navigateToRideOrderScreen(
              context,
              ServiceType.parcelDelivery,
              userLocation,
            );
          },
        ),
        GridItemCard(
          label: "Work / Events",
          icon: Icons.work_outline_rounded,
          accent: AppColors.workTeal,
          onTap: () {
            _navigateToRideOrderScreen(
              context,
              ServiceType.foodDelivery,
              userLocation,
            );
          },
        ),
      ],
    );
  }

  void _navigateToRideOrderScreen(
    BuildContext context,
    ServiceType serviceType,
    LatLng? userLocation,
  ) {
    Navigator.of(context)
        .push(
          PageRouteBuilder(
            maintainState: true,
            transitionDuration: const Duration(milliseconds: 300),
            pageBuilder: (_, _, _) => RideOrderScreen(
              serviceType: serviceType,
              initialLocation: userLocation != null
                  ? PickupLocation(
                      latitude: userLocation.latitude,
                      longitude: userLocation.longitude,
                      formattedAddress: 'Current Location',
                    )
                  : null,
              preloaded: userLocation != null,
            ),
            transitionsBuilder: (_, animation, _, child) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 1),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              );
            },
          ),
        )
        .then((_) {});
  }
}
