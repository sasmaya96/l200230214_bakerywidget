import 'package:flutter/material.dart';
import '../models/bread_item.dart';

class BreadDetailDialog extends StatelessWidget {
  final BreadItem item;
  final VoidCallback onDelete;
  final VoidCallback onFavoriteToggle;

  const BreadDetailDialog({
    super.key,
    required this.item,
    required this.onDelete,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(item.name),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.network(item.imageUrl, height: 150, fit: BoxFit.cover),
          const SizedBox(height: 10),
          Text(item.category, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(item.description),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(item.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
          onPressed: () {
            onFavoriteToggle();
            Navigator.pop(context);
          },
        ),
        TextButton(
          onPressed: () {
            onDelete();
            Navigator.pop(context);
          },
          child: const Text('Hapus', style: TextStyle(color: Colors.red)),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Tutup'),
        ),
      ],
    );
  }
}
