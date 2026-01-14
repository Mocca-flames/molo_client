import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:molo_client/delivery/order/domain/models/service_type.dart';
import '../../ride/presentation/ride_screen.dart';

import 'widgets/home_header.dart';
import 'widgets/main_grid.dart';
import 'widgets/smart_action_banner.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: IndexedStack(
        index: _currentIndex,
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  HomeHeader(username: "Junior"),
                  SizedBox(height: 22),
                  SmartActionBanner(),
                  SizedBox(height: 20),
                  Expanded(child: MainGrid()),
                ],
              ),
            ),
          ),
          // Pre-cached RideOrderScreen
          const RideOrderScreen(preloaded: true, serviceType: ServiceType.rideHailing,),
        ],
      ),
    );
  }
}
