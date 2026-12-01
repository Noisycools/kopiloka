import '../../domain/entities/menu_item.dart';
import '../../domain/repositories/menu_repository.dart';
import '../datasources/menu_local_datasource.dart';

class MenuRepositoryImpl implements MenuRepository {
  const MenuRepositoryImpl(this._localDataSource);

  final MenuLocalDataSource _localDataSource;

  @override
  List<MenuItem> getMenuItems() {
    return _localDataSource
        .fetchDummyMenus()
        .map((model) => model.toEntity())
        .toList();
  }
}
