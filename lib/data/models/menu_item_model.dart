import '../../domain/entities/menu_category.dart';
import '../../domain/entities/menu_item.dart';

class MenuItemModel extends MenuItem {
  const MenuItemModel({
    required super.id,
    required super.name,
    required super.subtitle,
    required super.origin,
    required super.tastingNotes,
    required super.category,
    required super.price,
    required super.rating,
    required super.reviewCount,
    required super.prepTime,
    required super.imageAsset,
    required super.isFeatured,
    required super.badge,
  });

  factory MenuItemModel.fromMap(Map<String, dynamic> map) {
    return MenuItemModel(
      id: map['id'] as String,
      name: map['name'] as String,
      subtitle: map['subtitle'] as String,
      origin: map['origin'] as String,
      tastingNotes: map['tastingNotes'] as String,
      category: map['category'] as MenuCategory,
      price: map['price'] as int,
      rating: (map['rating'] as num).toDouble(),
      reviewCount: map['reviewCount'] as int,
      prepTime: map['prepTime'] as String,
      imageAsset: map['imageAsset'] as String,
      isFeatured: map['isFeatured'] as bool,
      badge: map['badge'] as String,
    );
  }

  MenuItem toEntity() {
    return MenuItem(
      id: id,
      name: name,
      subtitle: subtitle,
      origin: origin,
      tastingNotes: tastingNotes,
      category: category,
      price: price,
      rating: rating,
      reviewCount: reviewCount,
      prepTime: prepTime,
      imageAsset: imageAsset,
      isFeatured: isFeatured,
      badge: badge,
    );
  }
}
