import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:molo_client/features/current_location/infrastructure/location_service.dart';

class SearchBarField extends ConsumerStatefulWidget {
  final TextEditingController controller;
  final Function(String) onChanged;
  final VoidCallback onClear;
  final bool isPickup; // Add this parameter to distinguish pickup/dropoff

  const SearchBarField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
    required this.isPickup, // Required parameter
  });

  @override
  ConsumerState<SearchBarField> createState() => _SearchBarFieldState();
}

class _SearchBarFieldState extends ConsumerState<SearchBarField> {
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    // Only autofill for pickup location
    if (widget.isPickup) {
      _autofillCurrentLocation();
    }
  }

  Future<void> _autofillCurrentLocation() async {
    if (_initialized) return;
    _initialized = true;

    // Set temporary text
    widget.controller.text = "Fetching your location...";

    // Call the search process automatically
    widget.onChanged(widget.controller.text);

    try {
      // Fetch the current address using the location service
      final loc = await ref
          .read(locationServiceProvider)
          .fetchAndGeocodeCurrentLocation();

      if (!mounted) return;

      // Update with the real address
      widget.controller.text = loc.formattedAddress;
      widget.onChanged(loc.formattedAddress);
    } catch (e) {
      // Handle error, e.g., permission denied
      if (!mounted) return;

      widget.controller.text = "Could not fetch location";
      widget.onChanged(widget.controller.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Dynamic hint text based on pickup/dropoff
    final hintText = widget.isPickup 
        ? 'Search for pickup location' 
        : 'Where do you want to go?';

    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        controller: widget.controller,
        autofocus: true,
        onChanged: widget.onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey[400],
            fontWeight: FontWeight.normal,
          ),
          prefixIcon: Icon(
            widget.isPickup ? Icons.circle : Icons.location_on,
            color: widget.isPickup ? Colors.blue : Colors.red,
          ),
          suffixIcon: widget.controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: widget.onClear,
                )
              : null,
          filled: true,
          fillColor: Colors.grey[50],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: widget.isPickup ? Colors.blue : Colors.red,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}