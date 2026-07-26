class FavoritesService {
  FavoritesService._();

  static final Set<String> _favorites = {};

  static bool isFavorite(String model) {
    return _favorites.contains(model);
  }

  static void toggle(String model) {
    if (_favorites.contains(model)) {
      _favorites.remove(model);
    } else {
      _favorites.add(model);
    }
  }

  static List<String> get favorites {
    return _favorites.toList();
  }
}