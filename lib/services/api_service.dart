import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  static Future<Map<String, dynamic>> _get(String url) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode != 200) {
      throw Exception('Грешка при вчитување (${response.statusCode})');
    }
    return jsonDecode(response.body);
  }

  static Future<List<Category>> getCategories() async {
    final data = await _get('$baseUrl/categories.php');
    final List list = data['categories'] ?? [];
    return list.map((e) => Category.fromJson(e)).toList();
  }

  static Future<List<Meal>> getMealsByCategory(String category) async {
    final data =
        await _get('$baseUrl/filter.php?c=${Uri.encodeComponent(category)}');
    final List list = data['meals'] ?? [];
    return list.map((e) => Meal.fromJson(e)).toList();
  }

  // search.php bara vo site kategorii, pa zatoa gi filtrirame
  // samo onie od izbranata kategorija
  static Future<List<Meal>> searchMeals(String query, String category) async {
    final data = await _get('$baseUrl/search.php?s=${Uri.encodeComponent(query)}');
    final List list = data['meals'] ?? [];
    return list
        .where((e) => e['strCategory'] == category)
        .map((e) => Meal.fromJson(e))
        .toList();
  }

  static Future<MealDetail?> getMealDetail(String id) async {
    final data = await _get('$baseUrl/lookup.php?i=$id');
    final List? list = data['meals'];
    if (list == null || list.isEmpty) return null;
    return MealDetail.fromJson(list[0]);
  }

  static Future<MealDetail?> getRandomMeal() async {
    final data = await _get('$baseUrl/random.php');
    final List? list = data['meals'];
    if (list == null || list.isEmpty) return null;
    return MealDetail.fromJson(list[0]);
  }
}
