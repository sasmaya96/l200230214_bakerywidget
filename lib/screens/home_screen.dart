import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/bread_item.dart';
import '../widgets/bakery_logo.dart';
import '../widgets/bakery_title_richtext.dart';
import '../widgets/bread_grid.dart';
import '../widgets/add_bread_dialog.dart';
import '../widgets/bread_detail_dialog.dart';
import '../widgets/bread_search_delegate.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<BreadItem> _items = List.from(defaultBreadItems);

  void _onItemAdded(BreadItem item) {
    setState(() => _items.add(item));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Roti berhasil ditambahkan! 🍞'),
        backgroundColor: Color(0xFF6B3A1F),
      ),
    );
  }

  void _onItemDeleted(BreadItem item) {
    setState(() => _items.remove(item));
  }

  void _onFavoriteToggled(BreadItem item) {
    setState(() => item.isFavorite = !item.isFavorite);
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) => AddBreadDialog(onAdd: _onItemAdded),
    );
  }

  void _showDetailDialog(BreadItem item) {
    showDialog(
      context: context,
      builder: (_) => BreadDetailDialog(
        item: item,
        onDelete: () => _onItemDeleted(item),
        onFavoriteToggle: () => _onFavoriteToggled(item),
      ),
    );
  }

  void _handleMenuSelect(String value) {
    switch (value) {
      case 'tentang':
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Tentang',
                style: TextStyle(color: Color(0xFF6B3A1F))),
            content: const Text(
                'La Maison Bakery adalah toko roti artisan dengan cita rasa autentik dari seluruh dunia.'),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'))
            ],
          ),
        );
        break;
      case 'info':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Aplikasi masih dalam pengembangan 🚧'),
            backgroundColor: Colors.black87,
          ),
        );
        break;
      case 'favorit':
        final favs = _items.where((i) => i.isFavorite).toList();
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Favorit ❤️',
                style: TextStyle(color: Color(0xFF6B3A1F))),
            content: favs.isEmpty
                ? const Text('Belum ada favorit.')
                : Column(
              mainAxisSize: MainAxisSize.min,
              children: favs
                  .map((f) => ListTile(
                leading: const Icon(Icons.bakery_dining,
                    color: Color(0xFFB5813C)),
                title: Text(f.name),
              ))
                  .toList(),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'))
            ],
          ),
        );
        break;
      case 'keluar':
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Keluar'),
            content: const Text('Yakin ingin keluar dari aplikasi?'),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Tidak')),
              ElevatedButton(
                onPressed: () => SystemNavigator.pop(),
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6B3A1F)),
                child: const Text('Ya, Keluar',
                    style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Menu navigasi dibuka')),
            );
          },
        ),
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🥐 '),
            Text(
              'La Maison Bakery',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: BreadSearchDelegate(_items),
              );
            },
          ),
          PopupMenuButton<String>(
            onSelected: _handleMenuSelect,
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'tentang', child: Text('Tentang')),
              PopupMenuItem(value: 'info', child: Text('Info')),
              PopupMenuItem(value: 'favorit', child: Text('Favorit')),
              PopupMenuItem(value: 'keluar', child: Text('Keluar')),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const BakeryLogo(),
            const BakeryTitleRichText(),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton.icon(
                onPressed: _showAddDialog,
                icon: const Icon(Icons.add),
                label: const Text('Tambah Roti Baru'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B3A1F),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
            ),
            const SizedBox(height: 16),
            BreadGrid(
              items: _items,
              onItemTap: _showDetailDialog,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// Menjadi:
final crossAxisCount = 4;