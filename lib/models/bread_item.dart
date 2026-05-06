class BreadItem {
  final String name;
  final String category;
  final String description;
  final String imageUrl;
  bool isFavorite;

  BreadItem({
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    this.isFavorite = false,
  });
}

final List<BreadItem> defaultBreadItems = [
  BreadItem(
    name: 'Roti Tawar',
    category: 'Basic',
    description: 'Roti tawar lembut cocok untuk sarapan.',
    imageUrl: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400',
  ),
  BreadItem(
    name: 'Croissant',
    category: 'Pastry',
    description: 'Roti berlapis khas Perancis yang renyah.',
    imageUrl: 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=400',
  ),
  BreadItem(
    name: 'Sourdough',
    category: 'Artisan Bread',
    description: 'Asam alami, kulit tebal',
    imageUrl: 'https://images.unsplash.com/photo-1586444248902-2f64eddc13df?w=400',
  ),
  BreadItem(
    name: 'Muffin',
    category: 'Sweet',
    description: 'Kue mungil manis dengan berbagai topping.',
    imageUrl: 'https://images.unsplash.com/photo-1558961363-fa8fdf82db35?w=400',
  ),
];
