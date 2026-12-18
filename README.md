# Апликација за рецепти (надградба) - 233003

Лабораториска вежба 3 - надградба на апликацијата за рецепти од [лабораториска вежба 2](https://github.com/igor-markoski/lab2_MIS) (TheMealDB API).

## Што е ново

- **Омилени рецепти** - секоја картичка со јадење има копче со срце за додавање/отстранување од омилени. Омилените рецепти се прикажуваат на посебен екран (копчето со срце во AppBar на почетниот екран). Се чуваат локално со `shared_preferences`, па остануваат и по рестарт на апликацијата.
- **Firebase** - проектот е поврзан со Firebase (`lab3-mis-233003`) преку `flutterfire configure` (`firebase_options.dart`, `google-services.json`).
- **Нотификации** - со `firebase_messaging`:
  - се бара дозвола за нотификации и се зема FCM токенот
  - апликацијата е претплатена на topic `daily_recipe`, па може да прима push нотификации од Firebase
  - секој ден во **10:00** се закажува локален потсетник (`flutter_local_notifications`) да се отвори апликацијата и да се види рандом рецептот на денот
  - со клик на нотификацијата се отвора екранот "Рецепт на денот"

## Структура

```
lib/
  main.dart
  firebase_options.dart
  models/
    category.dart
    meal.dart
    meal_detail.dart
  services/
    api_service.dart
    favorites_service.dart
    notification_service.dart
  screens/
    categories_screen.dart
    meals_screen.dart
    meal_detail_screen.dart
    random_meal_screen.dart
    favorites_screen.dart
  widgets/
    category_card.dart
    meal_card.dart
    meal_detail_view.dart
    search_field.dart
```

## Screenshots

| Почетен екран | Копче за омилен рецепт |
|---|---|
| ![](screenshots/home.png) | ![](screenshots/meals_favorite_button.png) |

| Омилени рецепти | Дозвола за нотификации |
|---|---|
| ![](screenshots/favorites.png) | ![](screenshots/notification_permission.png) |

| Нотификација од Firebase | Отворен рецепт на денот од нотификацијата |
|---|---|
| ![](screenshots/notification.png) | ![](screenshots/notification_opened.png) |
