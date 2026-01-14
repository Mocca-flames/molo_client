import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:molo_client/features/ride/application/ride_notifier.dart';
import 'package:molo_client/features/ride/application/ride_search_provider.dart';
import 'package:molo_client/features/google_maps/infrastructure/location_service.dart';
import 'package:molo_client/features/google_maps/domain/models/map_location.dart';
import 'package:molo_client/features/ride/presentation/map_picker_screen.dart';

import 'widgets/search_bar.dart';
import 'widgets/search_quick_action.dart';
import 'widgets/search_suggestion_list.dart';

class LocationSearchScreen extends ConsumerStatefulWidget {
  final bool isPickup;

  const LocationSearchScreen({super.key, required this.isPickup});

  @override
  ConsumerState<LocationSearchScreen> createState() =>
      _LocationSearchScreenState();
}

class _LocationSearchScreenState extends ConsumerState<LocationSearchScreen> {
  late TextEditingController _searchController;
  Timer? _debounce;
  bool _isLoadingDetails = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(rideSearchProvider.notifier).clearSearchResults();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (query.trim().isEmpty) {
        ref.read(rideSearchProvider.notifier).clearSearchResults();
      } else {
        ref.read(rideSearchProvider.notifier).searchLocations(query.trim());
      }
    });
  }

  Future<void> _onLocationSelected(MapLocation loc) async {
    if (widget.isPickup) {
      ref.read(rideProvider.notifier).setPickupLocation(loc);
    } else {
      ref.read(rideProvider.notifier).setDropoffLocation(loc);
    }

    if (mounted) Navigator.pop(context);
  }

  Future<void> _onSuggestionTap(Map<String, dynamic> s) async {
    final placeId = s['place_id'];
    if (placeId == null) return;

    setState(() => _isLoadingDetails = true);
    try {
      final loc = await ref
          .read(rideSearchProvider.notifier)
          .selectLocation(placeId);
      if (loc == null) return;

      await _onLocationSelected(loc);
    } finally {
      if (mounted) setState(() => _isLoadingDetails = false);
    }
  }

  Future<void> _useCurrentLocation() async {
    setState(() => _isLoadingDetails = true);
    try {
      final current = await ref
          .read(locationServiceProvider.notifier)
          .getCurrentLocation();
      if (current != null) {
        ref.read(rideProvider.notifier).setPickupLocation(current);
        ref.read(rideProvider.notifier).setCurrentLocation(current);
        if (mounted) Navigator.pop(context);
      }
    } finally {
      if (mounted) setState(() => _isLoadingDetails = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final suggestions = ref.watch(rideSearchProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isPickup ? 'Set Pickup Location' : 'Set Drop-off Location',
        ),
      ),
      body: Column(
        children: [
          SearchBarField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            onClear: () =>
                ref.read(rideSearchProvider.notifier).clearSearchResults(),
            isPickup: widget.isPickup,
          ),

          if (_searchController.text.isEmpty)
            SearchQuickActions(
              isPickup: widget.isPickup,
              onUseCurrent: _useCurrentLocation,
              onPickOnMap: () async {
                final result = await Navigator.push<MapLocation>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MapPickerScreen(isPickup: widget.isPickup),
                  ),
                );
                if (result != null) {
                  await _onLocationSelected(result);
                }
              },
            ),

          if (_isLoadingDetails)
            const Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(),
            ),

          Expanded(
            child: SearchSuggestionList(
              suggestions: suggestions,
              onTap: _onSuggestionTap,
            ),
          ),
        ],
      ),
    );
  }
}
