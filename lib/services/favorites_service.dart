import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

// Gi cuva omilenite recepti lokalno na telefonot
class FavoritesService {
  static const String _key = 'favorite_meals';
  static List<Meal> favorites = [];

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);
    if (data != null) {
      final List list = jsonDecode(data);
      favorites = list.map((e) => Meal.fromJson(e)).toList();
    }
  }

  static Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final data = jsonEncode(favorites.map((m) => m.toJson()).toList());
    await prefs.setString(_key, data);
  }

  static bool isFavorite(String id) {
    return favorites.any((m) => m.id == id);
  }

  static Future<void> toggle(Meal meal) async {
    if (isFavorite(meal.id)) {
      favorites.removeWhere((m) => m.id == meal.id);
    } else {
      favorites.add(meal);
    }
    await _save();
  }
}
