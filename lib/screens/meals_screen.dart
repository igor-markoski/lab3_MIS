import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_card.dart';
import '../widgets/search_field.dart';
import 'meal_detail_screen.dart';
import 'random_meal_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Meal> _allMeals = [];
  List<Meal> _meals = [];
  bool _loading = true;
  String? _error;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final meals = await ApiService.getMealsByCategory(widget.category);
      if (!mounted) return;
      setState(() {
        _allMeals = meals;
        _meals = meals;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Не може да се вчитаат јадењата.';
        _loading = false;
      });
    }
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    if (query.trim().isEmpty) {
      setState(() {
        _meals = _allMeals;
        _loading = false;
        _error = null;
      });
      return;
    }
    setState(() {});
    // cekame malku dodeka korisnikot pishuva za da ne pravime request za sekoja bukva
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _searchMeals(query.trim());
    });
  }

  Future<void> _searchMeals(String query) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await ApiService.searchMeals(query, widget.category);
      // ako vo megjuvreme se promenil tekstot, ne go prikazuvame stariot rezultat
      if (!mounted || _searchController.text.trim() != query) return;
      setState(() {
        _meals = results;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Грешка при пребарување.';
        _loading = false;
      });
    }
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                if (_searchController.text.trim().isEmpty) {
                  _loadMeals();
                } else {
                  _searchMeals(_searchController.text.trim());
                }
              },
              child: const Text('Обиди се повторно'),
            ),
          ],
        ),
      );
    }
    if (_meals.isEmpty) {
      return Center(
        child: Text('Нема пронајдено јадења во ${widget.category}'),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
        childAspectRatio: 0.8,
      ),
      itemCount: _meals.length,
      itemBuilder: (context, index) {
        final meal = _meals[index];
        return MealCard(
          meal: meal,
          isFavorite: FavoritesService.isFavorite(meal.id),
          onFavoriteTap: () async {
            await FavoritesService.toggle(meal);
            setState(() {});
          },
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    MealDetailScreen(mealId: meal.id, mealName: meal.name),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.casino),
            tooltip: 'Рандом рецепт на денот',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RandomMealScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SearchField(
            controller: _searchController,
            hint: 'Пребарај во ${widget.category}...',
            onChanged: _onSearchChanged,
          ),
          if (!_loading && _error == null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Пронајдени јадења: ${_meals.length}',
                  style: TextStyle(color: Colors.grey.shade700),
                ),
              ),
            ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }
}
