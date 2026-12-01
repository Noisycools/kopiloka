enum SortOption {
  popular,
  lowestPrice,
  highestRating;

  String get label {
    switch (this) {
      case SortOption.popular:
        return 'Populer';
      case SortOption.lowestPrice:
        return 'Termurah';
      case SortOption.highestRating:
        return 'Rating';
    }
  }
}
