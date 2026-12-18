# Апликација за рецепти - 233003

Лабораториска вежба 2 - Flutter апликација за рецепти која користи [TheMealDB API](https://www.themealdb.com/api.php).

## Функционалности

- **Категории** - почетниот екран ги прикажува сите категории (`categories.php`) во картички со слика, име и краток опис. Категориите може да се пребаруваат по име.
- **Јадења по категорија** - при клик на категорија се отвора нов екран со сите јадења од таа категорија (`filter.php?c=`) прикажани во grid со слика и име. Пребарувањето користи `search.php?s=` и ги прикажува само јадењата од избраната категорија.
- **Детален рецепт** - при клик на јадење се вчитува целиот рецепт (`lookup.php?i=`): слика, име, категорија, потекло, листа на состојки со количини, инструкции и копче за YouTube (ако постои линк).
- **Рецепт на денот** - копче (коцка) во AppBar кое отвора рандом рецепт (`random.php`) со сите детали. Со копчето за освежување се добива друг рецепт.

## Структура

```
lib/
  main.dart
  models/
    category.dart
    meal.dart
    meal_detail.dart
  services/
    api_service.dart
  screens/
    categories_screen.dart
    meals_screen.dart
    meal_detail_screen.dart
    random_meal_screen.dart
  widgets/
    category_card.dart
    meal_card.dart
    meal_detail_view.dart
    search_field.dart
```

Користени пакети: `http` (за API повиците) и `url_launcher` (за отворање на YouTube линкот).

## Screenshots

| Категории | Пребарување категории |
|---|---|
| ![](screenshots/categories.png) | ![](screenshots/categories_search.png) |

| Јадења од категорија | Пребарување јадења |
|---|---|
| ![](screenshots/meals.png) | ![](screenshots/meals_search.png) |

| Детален рецепт | Состојки и инструкции |
|---|---|
| ![](screenshots/meal_detail.png) | ![](screenshots/meal_detail_ingredients.png) |

| Рецепт на денот |
|---|
| ![](screenshots/random_meal.png) |
