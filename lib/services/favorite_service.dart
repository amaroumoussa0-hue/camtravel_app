import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {

  static const String key =
      "favorite_tours";

  // =====================
  // GET FAVORITES
  // =====================

  static Future<List<String>>
      getFavorites() async {

    final prefs =
        await SharedPreferences
            .getInstance();

    return prefs
            .getStringList(key) ??
        [];
  }

  // =====================
  // TOGGLE FAVORITE
  // =====================

  static Future<void>
      toggleFavorite(
    String tourId,
  ) async {

    final prefs =
        await SharedPreferences
            .getInstance();

    List<String> favorites =
        prefs.getStringList(key) ??
            [];

    if (favorites.contains(
        tourId)) {

      favorites.remove(tourId);

    } else {

      favorites.add(tourId);
    }

    await prefs.setStringList(
      key,
      favorites,
    );
  }

  // =====================
  // IS FAVORITE
  // =====================

  static Future<bool>
      isFavorite(
    String tourId,
  ) async {

    final prefs =
        await SharedPreferences
            .getInstance();

    List<String> favorites =
        prefs.getStringList(key) ??
            [];

    return favorites.contains(
        tourId);
  }
}