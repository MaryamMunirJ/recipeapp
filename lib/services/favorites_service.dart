import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavoritesService {
  static String get favoritesKey {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return 'favorite_recipes_guest';
    }

    return 'favorite_recipes_${user.uid}';
  }

  static Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(favoritesKey) ?? [];
  }

  static Future<void> saveFavorites(List<String> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(favoritesKey, favorites);
  }

  static Future<bool> isFavorite(String recipeName) async {
    final favorites = await getFavorites();
    return favorites.contains(recipeName);
  }

  static Future<void> toggleFavorite(String recipeName) async {
    final favorites = await getFavorites();

    if (favorites.contains(recipeName)) {
      favorites.remove(recipeName);
    } else {
      favorites.add(recipeName);
    }

    await saveFavorites(favorites);
  }
}