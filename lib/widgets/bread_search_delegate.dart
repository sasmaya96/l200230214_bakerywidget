import 'package:flutter/material.dart';
import '../models/bread_item.dart';

class BreadSearchDelegate extends SearchDelegate {
  final List<BreadItem> items;

  BreadSearchDelegate(this.items);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = items.where((i) => i.name.toLowerCase().contains(query.toLowerCase())).toList();
    return _buildList(results);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = items.where((i) => i.name.toLowerCase().contains(query.toLowerCase())).toList();
    return _buildList(suggestions);
  }

  Widget _buildList(List<BreadItem> list) {
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];
        return ListTile(
          title: Text(item.name),
          subtitle: Text(item.category),
          onTap: () {
            // Close and return item or handle navigation
            close(context, null);
          },
        );
      },
    );
  }
}
