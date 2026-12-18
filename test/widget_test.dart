import 'package:flutter_test/flutter_test.dart';

import 'package:meal_recipes/models/category.dart';
import 'package:meal_recipes/models/meal_detail.dart';

void main() {
  test('Category се парсира од JSON', () {
    final category = Category.fromJson({
      'idCategory': '1',
      'strCategory': 'Beef',
      'strCategoryThumb': 'https://www.themealdb.com/images/category/beef.png',
      'strCategoryDescription': 'Beef is the culinary name for meat from cattle.',
    });

    expect(category.id, '1');
    expect(category.name, 'Beef');
  });

  test('MealDetail ги зема само пополнетите состојки', () {
    final meal = MealDetail.fromJson({
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strCategory': 'Chicken',
      'strArea': 'Japanese',
      'strInstructions': 'Preheat oven to 350° F.',
      'strMealThumb': 'https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg',
      'strYoutube': 'https://www.youtube.com/watch?v=4aZr5hZXP_s',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': 'water',
      'strMeasure2': '1/2 cup',
      'strIngredient3': '',
      'strMeasure3': ' ',
      'strIngredient4': null,
      'strMeasure4': null,
    });

    expect(meal.name, 'Teriyaki Chicken Casserole');
    expect(meal.ingredients.length, 2);
    expect(meal.ingredients[0].name, 'soy sauce');
    expect(meal.ingredients[0].measure, '3/4 cup');
    expect(meal.youtube.isNotEmpty, true);
  });
}
