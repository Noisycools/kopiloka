import 'package:flutter/foundation.dart';

import '../../domain/entities/menu_category.dart';
import '../../domain/entities/menu_item.dart';
import '../../domain/entities/sort_option.dart';
import '../../domain/usecases/filter_menu_items.dart';
import '../../domain/usecases/get_menu_items.dart';

class MenuProvider extends ChangeNotifier {
  MenuProvider({
    required this._getMenuItems,
    required this._filterMenuItems,
  }) {
    _allItems = _getMenuItems();
  }

  final GetMenuItems _getMenuItems;
  final FilterMenuItems _filterMenuItems;

  late final List<MenuItem> _allItems;
  MenuCategory _selectedCategory = MenuCategory.all;
  String _searchQuery = '';
  bool _favoritesOnly = false;
  SortOption _sortOption = SortOption.popular;
  final Set<String> _favoriteIds = {'menu-01', 'menu-02'};
  final Map<String, int> _cartQuantities = {};

  MenuCategory get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get favoritesOnly => _favoritesOnly;
  SortOption get sortOption => _sortOption;
  int get favoriteCount => _favoriteIds.length;

  List<MenuItem> get featuredItems {
    return _allItems.where((item) => item.isFeatured).toList();
  }

  List<MenuItem> get filteredItems {
    return _filterMenuItems(
      items: _allItems,
      category: _selectedCategory,
      query: _searchQuery,
      favoritesOnly: _favoritesOnly,
      favoriteIds: _favoriteIds,
      sortOption: _sortOption,
    );
  }

  bool get hasActiveFilters {
    return _selectedCategory != MenuCategory.all ||
        _searchQuery.trim().isNotEmpty ||
        _favoritesOnly;
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);

  int quantityFor(String id) => _cartQuantities[id] ?? 0;

  int countByCategory(MenuCategory category) {
    if (category == MenuCategory.all) {
      return _allItems.length;
    }
    return _allItems.where((item) => item.category == category).length;
  }

  int get totalCartItems {
    return _cartQuantities.values.fold(0, (sum, count) => sum + count);
  }

  int get totalCartPrice {
    var total = 0;
    for (final entry in _cartQuantities.entries) {
      final item = _allItems.firstWhere((element) => element.id == entry.key);
      total += item.price * entry.value;
    }
    return total;
  }

  void selectCategory(MenuCategory category) {
    if (_selectedCategory == category) {
      return;
    }
    _selectedCategory = category;
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    if (_searchQuery == query) {
      return;
    }
    _searchQuery = query;
    notifyListeners();
  }

  void toggleFavoritesOnly() {
    _favoritesOnly = !_favoritesOnly;
    notifyListeners();
  }

  void selectSortOption(SortOption option) {
    if (_sortOption == option) {
      return;
    }
    _sortOption = option;
    notifyListeners();
  }

  void toggleFavorite(String itemId) {
    if (_favoriteIds.contains(itemId)) {
      _favoriteIds.remove(itemId);
    } else {
      _favoriteIds.add(itemId);
    }
    notifyListeners();
  }

  void incrementQuantity(String itemId) {
    _cartQuantities[itemId] = (_cartQuantities[itemId] ?? 0) + 1;
    notifyListeners();
  }

  void decrementQuantity(String itemId) {
    final current = _cartQuantities[itemId] ?? 0;
    if (current <= 1) {
      _cartQuantities.remove(itemId);
    } else {
      _cartQuantities[itemId] = current - 1;
    }
    notifyListeners();
  }

  void clearCart() {
    if (_cartQuantities.isEmpty) {
      return;
    }
    _cartQuantities.clear();
    notifyListeners();
  }

  void resetFilters() {
    _selectedCategory = MenuCategory.all;
    _searchQuery = '';
    _favoritesOnly = false;
    _sortOption = SortOption.popular;
    notifyListeners();
  }
}
