import 'package:flutter/material.dart';

class SearchSuggestionList extends StatelessWidget {
  final List suggestions;
  final Function(Map<String, dynamic>) onTap;

  const SearchSuggestionList({
    super.key,
    required this.suggestions,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: suggestions.length,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemBuilder: (_, index) {
        final s = suggestions[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.grey[100],
            child: const Icon(Icons.location_on, color: Colors.black54),
          ),
          title: Text(
            s['structured_formatting']?['main_text'] ??
                s['description'] ??
                '',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            s['structured_formatting']?['secondary_text'] ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          onTap: () => onTap(s),
        );
      },
    );
  }
}
