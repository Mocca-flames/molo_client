import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/ride_notifier.dart';

class PassengerSelector extends ConsumerWidget {
  const PassengerSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final passengerCount = ref.watch(rideProvider.select((s) => s.passengerCount));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Passengers',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          Row(
            children: [
              _buildButton(
                icon: Icons.remove,
                onTap: passengerCount > 1
                    ? () => ref.read(rideProvider.notifier).setPassengerCount(passengerCount - 1)
                    : null,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  '$passengerCount',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              _buildButton(
                icon: Icons.add,
                onTap: passengerCount < 8
                    ? () => ref.read(rideProvider.notifier).setPassengerCount(passengerCount + 1)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildButton({required IconData icon, VoidCallback? onTap}) {
    return Material(
      color: onTap != null ? Colors.grey[200] : Colors.grey[100],
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 20,
            color: onTap != null ? Colors.black : Colors.grey[400],
          ),
        ),
      ),
    );
  }
}