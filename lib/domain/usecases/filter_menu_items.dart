import '../entities/menu_category.dart';
import '../entities/menu_item.dart';
import '../entities/sort_option.dart';

class FilterMenuItems {
  const FilterMenuItems();

  List<MenuItem> call({
    required List<MenuItem> items,
    required MenuCategory category,
    required String query,
    required bool favoritesOnly,
    required Set<String> favoriteIds,
    required SortOption sortOption,
  }) {
    final normalizedQuery = query.trim().toLowerCase();

    final filtered = items.where((item) {
      final matchesCategory =
          category == MenuCategory.all || item.category == category;

      final matchesFavorite = !favoritesOnly || favoriteIds.contains(item.id);

      final matchesQuery = normalizedQuery.isEmpty ||
          item.name.toLowerCase().contains(normalizedQuery) ||
          item.subtitle.toLowerCase().contains(normalizedQuery) ||
          item.origin.toLowerCase().contains(normalizedQuery) ||
          item.tastingNotes.toLowerCase().contains(normalizedQuery) ||
          item.category.label.toLowerCase().contains(normalizedQuery);

      return matchesCategory && matchesFavorite && matchesQuery;
    }).toList();

    switch (sortOption) {
      case SortOption.popular:
        filtered.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
      case SortOption.lowestPrice:
        filtered.sort((a, b) => a.price.compareTo(b.price));
      case SortOption.highestRating:
        filtered.sort((a, b) {
          final ratingCompare = b.rating.compareTo(a.rating);
          if (ratingCompare != 0) {
            return ratingCompare;
          }
          return b.reviewCount.compareTo(a.reviewCount);
        });
    }

    return filtered;
  }
}
