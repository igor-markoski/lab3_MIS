import 'package:material_ui/material_ui.dart';
import '../models/meal_detail.dart';
import '../services/api_service.dart';
import '../widgets/meal_detail_view.dart';

class RandomMealScreen extends StatefulWidget {
  const RandomMealScreen({super.key});

  @override
  State<RandomMealScreen> createState() => _RandomMealScreenState();
}

class _RandomMealScreenState extends State<RandomMealScreen> {
  late Future<MealDetail?> _futureMeal;

  @override
  void initState() {
    super.initState();
    _futureMeal = ApiService.getRandomMeal();
  }

  void _loadAnother() {
    setState(() {
      _futureMeal = ApiService.getRandomMeal();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Рецепт на денот'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Друг рецепт',
            onPressed: _loadAnother,
          ),
        ],
      ),
      body: FutureBuilder<MealDetail?>(
        future: _futureMeal,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || snapshot.data == null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Не може да се вчита рецептот.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _loadAnother,
                    child: const Text('Обиди се повторно'),
                  ),
                ],
              ),
            );
          }
          return MealDetailView(meal: snapshot.data!);
        },
      ),
    );
  }
}
