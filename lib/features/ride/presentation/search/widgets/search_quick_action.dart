import 'package:flutter/material.dart';

class SearchQuickActions extends StatelessWidget {
  final bool isPickup;
  final VoidCallback onUseCurrent;
  final VoidCallback onPickOnMap;

  const SearchQuickActions({
    super.key,
    required this.isPickup,
    required this.onUseCurrent,
    required this.onPickOnMap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (isPickup)
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue[50],
              child: const Icon(Icons.my_location, color: Colors.blue),
            ),
            title: const Text('Use Current Location'),
            subtitle: const Text('Auto-detect your location'),
            onTap: onUseCurrent,
          ),
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.green[50],
            child: const Icon(Icons.map, color: Colors.green),
          ),
          title: const Text('Pick on Map'),
          subtitle: const Text('Select by dragging map'),
          onTap: onPickOnMap,
        ),
        const Divider(),
      ],
    );
  }
}
