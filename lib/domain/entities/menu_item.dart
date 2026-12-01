import 'menu_category.dart';

class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.origin,
    required this.tastingNotes,
    required this.category,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.prepTime,
    required this.imageAsset,
    required this.isFeatured,
    required this.badge,
  });

  final String id;
  final String name;
  final String subtitle;
  final String origin;
  final String tastingNotes;
  final MenuCategory category;
  final int price;
  final double rating;
  final int reviewCount;
  final String prepTime;
  final String imageAsset;
  final bool isFeatured;
  final String badge;
}
