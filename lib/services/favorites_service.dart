import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String _key = 'favorite_chants';

  // Récupérer les favoris
  static Future<Set<int>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    return list.map(int.parse).toSet();
  }

  // Vérifier si favori
  static Future<bool> isFavorite(int numero) async {
    final favorites = await getFavorites();
    return favorites.contains(numero);
  }

  // Ajouter / retirer
  static Future<void> toggleFavorite(int numero) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    if (favorites.contains(numero)) {
      favorites.remove(numero);
    } else {
      favorites.add(numero);
    }

    prefs.setStringList(
      _key,
      favorites.map((e) => e.toString()).toList(),
    );
  }
}
