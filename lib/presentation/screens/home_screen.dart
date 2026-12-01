import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/currency_formatter.dart';
import '../../domain/entities/menu_category.dart';
import '../providers/menu_provider.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/empty_menu_state.dart';
import '../widgets/featured_banner_card.dart';
import '../widgets/home_header.dart';
import '../widgets/menu_grid_card.dart';
import '../widgets/order_summary_bar.dart';
import '../widgets/popular_strip_card.dart';
import '../widgets/search_and_sort_bar.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleResetFilters(MenuProvider provider) {
    _searchController.clear();
    provider.resetFilters();
  }

  void _handlePlaceOrder(MenuProvider provider) {
    final totalItems = provider.totalCartItems;
    final totalPrice = CurrencyFormatter.formatRupiah(provider.totalCartPrice);
    provider.clearCart();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Pesanan $totalItems item ($totalPrice) sedang disiapkan barista.',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<MenuProvider>(
          builder: (context, provider, _) {
            final featuredItems = provider.featuredItems;
            final filteredItems = provider.filteredItems;
            final hasCart = provider.totalCartItems > 0;
            final textScale =
                MediaQuery.textScalerOf(context).scale(1.0).clamp(1.0, 1.35);
            final popularStripHeight = (124 * textScale).ceilToDouble();

            return Stack(
              children: [
                SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    16,
                    20,
                    hasCart ? 104 : 28,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HomeHeader(
                        favoriteCount: provider.favoriteCount,
                        favoritesOnly: provider.favoritesOnly,
                        onToggleFavoritesOnly: provider.toggleFavoritesOnly,
                      ),
                      const SizedBox(height: 18),
                      FeaturedBannerCard(
                        onExploreSignature: () {
                          provider.selectCategory(MenuCategory.signature);
                        },
                      ),
                      const SizedBox(height: 18),
                      SearchAndSortBar(
                        controller: _searchController,
                        searchQuery: provider.searchQuery,
                        sortOption: provider.sortOption,
                        onQueryChanged: provider.updateSearchQuery,
                        onClearQuery: () {
                          _searchController.clear();
                          provider.updateSearchQuery('');
                        },
                        onSortChanged: provider.selectSortOption,
                      ),
                      const SizedBox(height: 14),
                      CategoryFilterBar(
                        selectedCategory: provider.selectedCategory,
                        countByCategory: provider.countByCategory,
                        onSelectCategory: provider.selectCategory,
                      ),
                      if (!provider.hasActiveFilters) ...[
                        const SizedBox(height: 22),
                        const SectionHeader(
                          title: 'Pilihan Populer',
                          subtitle: 'Favorit pelanggan minggu ini',
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: popularStripHeight,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: featuredItems.length,
                            separatorBuilder: (context, index) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final item = featuredItems[index];
                              return PopularStripCard(
                                item: item,
                                isFavorite: provider.isFavorite(item.id),
                                onToggleFavorite: () =>
                                    provider.toggleFavorite(item.id),
                                onAddTap: () =>
                                    provider.incrementQuantity(item.id),
                              );
                            },
                          ),
                        ),
                      ],
                      const SizedBox(height: 22),
                      SectionHeader(
                        title: provider.favoritesOnly
                            ? 'Menu Favorit Saya'
                            : 'Katalog Menu',
                        subtitle: '${filteredItems.length} menu tersedia',
                        trailingLabel:
                            provider.hasActiveFilters ? 'Reset' : null,
                        onTrailingTap: provider.hasActiveFilters
                            ? () => _handleResetFilters(provider)
                            : null,
                      ),
                      const SizedBox(height: 12),
                      if (filteredItems.isEmpty)
                        EmptyMenuState(
                          favoritesOnly: provider.favoritesOnly,
                          onResetFilters: () => _handleResetFilters(provider),
                        )
                      else
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final crossAxisCount = constraints.maxWidth >= 960
                                ? 4
                                : constraints.maxWidth >= 640
                                    ? 3
                                    : 2;

                            return GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: filteredItems.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                mainAxisSpacing: 14,
                                crossAxisSpacing: 14,
                                mainAxisExtent: 288,
                              ),
                              itemBuilder: (context, index) {
                                final item = filteredItems[index];
                                return MenuGridCard(
                                  item: item,
                                  isFavorite: provider.isFavorite(item.id),
                                  quantity: provider.quantityFor(item.id),
                                  onToggleFavorite: () =>
                                      provider.toggleFavorite(item.id),
                                  onIncrement: () =>
                                      provider.incrementQuantity(item.id),
                                  onDecrement: () =>
                                      provider.decrementQuantity(item.id),
                                );
                              },
                            );
                          },
                        ),
                    ],
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 16,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    child: hasCart
                        ? OrderSummaryBar(
                            key: const ValueKey('order-summary-bar'),
                            totalItems: provider.totalCartItems,
                            totalPrice: provider.totalCartPrice,
                            onClear: provider.clearCart,
                            onOrder: () => _handlePlaceOrder(provider),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
                if (provider.favoritesOnly)
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 3,
                      color: AppColors.accent,
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
