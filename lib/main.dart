import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/datasources/menu_local_datasource.dart';
import 'data/repositories/menu_repository_impl.dart';
import 'domain/usecases/filter_menu_items.dart';
import 'domain/usecases/get_menu_items.dart';
import 'presentation/providers/menu_provider.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  runApp(const KopiLokaApp());
}

class KopiLokaApp extends StatelessWidget {
  const KopiLokaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const localDataSource = MenuLocalDataSource();
    const repository = MenuRepositoryImpl(localDataSource);
    const getMenuItems = GetMenuItems(repository);
    const filterMenuItems = FilterMenuItems();

    return ChangeNotifierProvider<MenuProvider>(
      create: (_) => MenuProvider(
        getMenuItems: getMenuItems,
        filterMenuItems: filterMenuItems,
      ),
      child: MaterialApp(
        title: 'KopiLoka',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
