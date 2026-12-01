import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class EmptyMenuState extends StatelessWidget {
  const EmptyMenuState({
    super.key,
    required this.favoritesOnly,
    required this.onResetFilters,
  });

  final bool favoritesOnly;
  final VoidCallback onResetFilters;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: const BoxDecoration(
                color: AppColors.surfaceVariant,
                shape: BoxShape.circle,
              ),
              child: Icon(
                favoritesOnly
                    ? Icons.favorite_border_rounded
                    : Icons.coffee_outlined,
                color: AppColors.accent,
                size: 28,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              favoritesOnly
                  ? 'Belum ada menu favorit di filter ini'
                  : 'Menu yang dicari belum ditemukan',
              style: textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              favoritesOnly
                  ? 'Tekan ikon hati pada menu favoritmu atau tampilkan kembali seluruh katalog.'
                  : 'Coba ubah kata kunci pencarian atau pilih kategori lain.',
              style: textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onResetFilters,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Reset Filter',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
