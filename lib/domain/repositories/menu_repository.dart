import '../entities/menu_item.dart';

abstract interface class MenuRepository {
  List<MenuItem> getMenuItems();
}
