import 'package:material_ui/material_ui.dart';
import '../models/meal_detail.dart';
import '../services/api_service.dart';
import '../widgets/meal_detail_view.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final String mealName;

  const MealDetailScreen({
    super.key,
    required this.mealId,
    required this.mealName,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  late Future<MealDetail?> _futureMeal;

  @override
  void initState() {
    super.initState();
    _futureMeal = ApiService.getMealDetail(widget.mealId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mealName),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<MealDetail?>(
        future: _futureMeal,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Грешка при вчитување на рецептот.'));
          }
          if (snapshot.data == null) {
            return const Center(child: Text('Рецептот не е пронајден.'));
          }
          return MealDetailView(meal: snapshot.data!);
        },
      ),
    );
  }
}
