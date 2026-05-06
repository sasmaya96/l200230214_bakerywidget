import 'package:flutter/material.dart';
import '../models/bread_item.dart';

/// Widget 5: Form dengan 3 TextFormField + validasi masing-masing field
class AddBreadDialog extends StatefulWidget {
  final void Function(BreadItem) onAdd;

  const AddBreadDialog({super.key, required this.onAdd});

  @override
  State<AddBreadDialog> createState() => _AddBreadDialogState();
}

class _AddBreadDialogState extends State<AddBreadDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _imageCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _categoryCtrl.dispose();
    _descCtrl.dispose();
    _imageCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final newItem = BreadItem(
        name: _nameCtrl.text,
        category: _categoryCtrl.text,
        description: _descCtrl.text,
        imageUrl: _imageCtrl.text.isEmpty
            ? 'https://images.unsplash.com/photo-1517433670267-08bbd4be890f?w=400'
            : _imageCtrl.text,
      );
      widget.onAdd(newItem);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Tambah Roti Baru',
        style: TextStyle(color: Color(0xFF6B3A1F), fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Field 1: Nama Roti
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nama Roti',
                  prefixIcon: Icon(Icons.bakery_dining, color: Color(0xFFB5813C)),
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Wajib diisi';
                  if (val.length < 3) return 'Minimal 3 karakter';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Field 2: Kategori
              TextFormField(
                controller: _categoryCtrl,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  prefixIcon: Icon(Icons.category, color: Color(0xFFB5813C)),
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Wajib diisi';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Field 3: Deskripsi
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                  prefixIcon: Icon(Icons.description, color: Color(0xFFB5813C)),
                ),
                maxLines: 2,
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Wajib diisi';
                  if (val.length < 5) return 'Deskripsi terlalu singkat';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Field 4: URL Gambar (opsional)
              TextFormField(
                controller: _imageCtrl,
                decoration: const InputDecoration(
                  labelText: 'URL Gambar (opsional)',
                  prefixIcon: Icon(Icons.image, color: Color(0xFFB5813C)),
                ),
                validator: (val) {
                  if (val != null && val.isNotEmpty) {
                    if (!val.startsWith('http')) {
                      return 'URL harus diawali http/https';
                    }
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6B3A1F),
            foregroundColor: Colors.white,
          ),
          child: const Text('Tambah'),
        ),
      ],
    );
  }
}