import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';


import '../../../../config/constants/app_colors.dart';
import '../../../../delivery/delete/infrastracture/delete_orders_repository.dart';
import '../../../../delivery/estimation/application/cost_estimation_notifier.dart';
import '../../../../delivery/estimation/domain/models/cost_estimate_request.dart';
import '../../../../delivery/order/domain/models/order_request.dart';
import '../../../../delivery/order/domain/models/service_type.dart';
import '../../../../delivery/order/infrastructure/orders_repository.dart';
import '../../../../delivery/payment/applicatoion/payment_create_notifier.dart';
import '../../../../delivery/payment/domain/models/payment_create_request.dart';
import '../../../../utils/location_utils.dart';
import '../../../auth/data/firebase_auth_repository.dart';
import '../../../google_maps/domain/models/map_location.dart';
import '../../application/bottom_sheet_height_provider.dart';

class CostEstimationBottomSheet extends ConsumerStatefulWidget {
  final ServiceType serviceType;
  final MapLocation pickupLocation;
  final MapLocation dropoffLocation;

  const CostEstimationBottomSheet({
    super.key,
    required this.serviceType,
    required this.pickupLocation,
    required this.dropoffLocation,
  });

  @override
  ConsumerState<CostEstimationBottomSheet> createState() =>
      _CostEstimationBottomSheetState();
}

class _CostEstimationBottomSheetState
    extends ConsumerState<CostEstimationBottomSheet> {
  late final DraggableScrollableController _draggableScrollableController;
  var logger = Logger(printer: PrettyPrinter());

  @override
  void initState() {
    super.initState();
    _draggableScrollableController = DraggableScrollableController();
    _draggableScrollableController.addListener(_onBottomSheetChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchEstimation();
    });
  }

  @override
  void dispose() {
    _draggableScrollableController.removeListener(_onBottomSheetChanged);
    super.dispose();
  }

  void _onBottomSheetChanged() {
    final currentHeight = _draggableScrollableController.pixels;
    ref.read(bottomSheetHeightProvider.notifier).setHeight(currentHeight);
  }

  void _fetchEstimation() {
    final request = CostEstimateRequest(
      serviceType: widget.serviceType,
      pickupLatitude: widget.pickupLocation.latitude,
      pickupLongitude: widget.pickupLocation.longitude,
      dropoffLatitude: widget.dropoffLocation.latitude,
      dropoffLongitude: widget.dropoffLocation.longitude,
      passengerCount: 1,
      vehicleType: 'standard',
    );

    ref.read(costEstimationProvider.notifier).estimateCost(request);
  }

  @override
  Widget build(BuildContext context) {
    final estimationState = ref.watch(costEstimationProvider);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: DraggableScrollableSheet(
        controller: _draggableScrollableController,
        initialChildSize: 0.65,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return Column(
            children: [
              // 1. Drag Handle
              const SizedBox(height: 12),
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.borderLight, // Using theme border color
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // 2. Header Row (Back + Title) - Removed dead space
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      color: AppColors.textLight,
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      style: IconButton.styleFrom(
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Trip Details', // Or "Tour Trip"
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textLight,
                      ),
                    ),
                  ],
                ),
              ),

              const Divider(height: 1, color: AppColors.borderLight),

              // 3. Scrollable Content
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  children: [
                    estimationState.when(
                      data: (estimate) => estimate != null
                          ? _buildEstimateContent(estimate)
                          : _buildLoadingSkeleton(),
                      loading: () => _buildLoadingSkeleton(),
                      error: (error, _) => _buildErrorState(error.toString()),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEstimateContent(dynamic estimate) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Route info
        _buildRouteInfo(),

        const SizedBox(height: 24),

        // Modern Flat Price Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.backgroundLight,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.primary,
              width: 1.5,
            ), // Highlighted border
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Estimation',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textLight.withValues(alpha: 0.6),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'R ${estimate.estimate?.total?.toStringAsFixed(2) ?? 'N/A'}',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.textLight,
                            ),
                      ),
                    ],
                  ),

                  // Time Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _formatDuration(
                            estimate.estimate?.estimatedDurationMinutes,
                          ),
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),
        _buildPaymentMethodSection(),
        const SizedBox(height: 32),

        // Confirm button
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () async {
              if (!mounted) return;

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Processing request...')),
              );
              // Step 1 - Delete existing orders
              try {
                // Call delete API
                await ref
                    .read(deleteOrdersRepositoryProvider)
                    .deleteAllOrders();

                if (!mounted) return;

                // SUCCESS: Add your success logic here
                // Step 2 - Create new order
                try {
                  if (!mounted) return;

                  final clientId = ref
                      .read(firebaseAuthRepositoryProvider)
                      .currentUser
                      ?.uid;

                  if (clientId == null) {
                    throw Exception(
                      'User is not logged in. Cannot create order.',
                    );
                  }

                  final calculatedDistanceKm = calculateDistanceKm(
                    widget.pickupLocation,
                    widget.dropoffLocation,
                  );

                  final orderRequest = OrderRequest(
                    orderType: widget.serviceType,
                    pickupAddress:
                        widget.pickupLocation.address ?? 'Pickup Location',
                    pickupLatitude: widget.pickupLocation.latitude.toString(),
                    pickupLongitude: widget.pickupLocation.longitude.toString(),
                    dropoffAddress:
                        widget.dropoffLocation.address ?? 'Dropoff Location',
                    dropoffLatitude: widget.dropoffLocation.latitude.toString(),
                    dropoffLongitude: widget.dropoffLocation.longitude
                        .toString(),
                    passengerCount: 1,
                    vehicleType: 'standard', // Based on _fetchEstimation()
                    distanceKm: calculatedDistanceKm.toStringAsFixed(2),
                    clientId: clientId,
                  );

                  if (!mounted) return;

                  final orderResponse = await ref
                      .read(ordersRepositoryProvider)
                      .createOrder(orderRequest);

                  // Step 3 - Create payment record (Cash only for now)
                  final paymentAmount = estimate.estimate?.total as double?;
                  final orderId = orderResponse.id as String?;

                  if (orderId == null || paymentAmount == null) {
                  } else {
                    final paymentRequest = PaymentCreateRequest(
                      orderId: orderId,
                      requestId: 'CASH_ORDER_$orderId',
                      clientId: clientId,
                      paymentType: 'client_payment',
                      amount: paymentAmount,
                      currency: 'ZAR',
                      paymentMethod: 'CASH',
                    );

                    if (!mounted) return;

                    await ref
                        .read(paymentCreateProvider.notifier)
                        .createPayment(paymentRequest);
                  }

                  logger.i('Order and Payment successful. Mounted: $mounted');
                  if (!mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Order and Payment initiated successfully.',
                      ),
                    ),
                  );
                } catch (e) {
                  logger.d('Creating Order Failed: $e');
                }
                // 3. Update local state
                // setState(() => ordersCleared = true);

                // 4. Show success dialog
              } catch (e) {
                if (!mounted) return;

                // FAILURE: Add your failure logic here
                logger.d('Delete failed: $e');

                // Example failure actions:
                // 1. Log error to analytics
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Failed to delete orders: $e')),
                );
              }
            },
            child: const Text("Request Ride"),
          ),
        ),
      ],
    );
  }

  Widget _buildRouteInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          _buildLocationRow(
            isPickup: true,
            address: widget.pickupLocation.address ?? 'Pickup location',
          ),

          // Custom Connector Line
          Padding(
            padding: const EdgeInsets.only(left: 11), // Align with icons
            child: Container(
              height: 24,
              width: 2,
              decoration: BoxDecoration(
                color: AppColors.borderLight,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),

          _buildLocationRow(
            isPickup: false,
            address: widget.dropoffLocation.address ?? 'Drop-off location',
          ),
        ],
      ),
    );
  }

  Widget _buildLocationRow({required bool isPickup, required String address}) {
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

  Widget _buildLoadingSkeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Route card skeleton
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Column(
            children: [
              _buildSkeletonLocationRow(),
              Padding(
                padding: const EdgeInsets.only(left: 11),
                child: Container(
                  height: 24,
                  width: 2,
                  color: AppColors.borderLight,
                ),
              ),
              _buildSkeletonLocationRow(),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Price card skeleton
        Container(
          height: 100,
          decoration: BoxDecoration(
            color: AppColors.backgroundLight,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderLight),
          ),
          padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 80,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
              Container(
                width: 60,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 32),

        // Button skeleton
        Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ],
    );
  }

  Widget _buildSkeletonLocationRow() {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 10,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState(String error) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline_rounded, size: 48, color: AppColors.danger),
          const SizedBox(height: 16),
          Text(
            'Estimation Failed',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'We couldn\'t calculate the price right now.',
            style: TextStyle(color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: _fetchEstimation,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textLight,
                side: const BorderSide(color: AppColors.textLight),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Try Again'),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(int? minutes) {
    if (minutes == null) return 'N/A';
    if (minutes < 60) {
      return '$minutes min';
    } else {
      final hours = minutes ~/ 60;
      final remainingMinutes = minutes % 60;
      if (remainingMinutes == 0) {
        return '$hours ${hours == 1 ? 'hr' : 'hrs'}';
      } else {
        return '$hours hr $remainingMinutes min';
      }
    }
  }

  Widget _buildPaymentMethodSection() {
    // Phase 1: Cash Only (Non-interactive display)
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        children: [
          const Icon(Icons.money, color: AppColors.primary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Payment Method',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textLight.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Cash',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          // Placeholder for future 'Change' icon/button
          Icon(
            Icons.lock_outline_rounded,
            color: AppColors.textLight.withValues(alpha: 0.3),
            size: 20,
          ),
        ],
      ),
    );
  }
}
