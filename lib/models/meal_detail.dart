class Ingredient {
  final String name;
  final String measure;

  Ingredient({required this.name, required this.measure});
}

// Cel recept so site detali (od lookup.php i random.php)
class MealDetail {
  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final String youtube;
  final List<Ingredient> ingredients;

  MealDetail({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.category,
    required this.area,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    // API-to vrakja strIngredient1..20 i strMeasure1..20 kako posebni polinja
    List<Ingredient> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      String? ingredient = json['strIngredient$i'];
      String? measure = json['strMeasure$i'];
      if (ingredient != null && ingredient.trim().isNotEmpty) {
        ingredients.add(Ingredient(
          name: ingredient.trim(),
          measure: measure?.trim() ?? '',
        ));
      }
    }

    return MealDetail(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? json['strCountry'] ?? '',
      instructions: json['strInstructions'] ?? '',
      youtube: json['strYoutube'] ?? '',
      ingredients: ingredients,
    );
  }
}
