import '../entities/menu_item.dart';
import '../repositories/menu_repository.dart';

class GetMenuItems {
  const GetMenuItems(this._repository);

  final MenuRepository _repository;

  List<MenuItem> call() {
    return _repository.getMenuItems();
  }
}
