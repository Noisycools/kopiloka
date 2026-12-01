enum MenuCategory {
  all,
  espresso,
  signature,
  manualBrew,
  pastry;

  String get label {
    switch (this) {
      case MenuCategory.all:
        return 'Semua';
      case MenuCategory.espresso:
        return 'Espresso';
      case MenuCategory.signature:
        return 'Signature';
      case MenuCategory.manualBrew:
        return 'Manual Brew';
      case MenuCategory.pastry:
        return 'Pastry';
    }
  }
}
