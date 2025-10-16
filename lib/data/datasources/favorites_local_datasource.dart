import 'package:shared_preferences/shared_preferences.dart';

class FavoritesLocalDataSource {
  static const String _key = 'favorite_users';

  // Get all favorite user IDs
  Future<Set<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? favorites = prefs.getStringList(_key);
    return favorites?.toSet() ?? {};
  }

  // Toggle favorite status (add if not exists, remove if exists)
  Future<void> toggleFavorite(String uuid) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    
    if (favorites.contains(uuid)) {
      favorites.remove(uuid);
    } else {
      favorites.add(uuid);
    }
    
    await prefs.setStringList(_key, favorites.toList());
  }

  // Check if user is favorite
  Future<bool> isFavorite(String uuid) async {
    final favorites = await getFavorites();
    return favorites.contains(uuid);
  }
}
