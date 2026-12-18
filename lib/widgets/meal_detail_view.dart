import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal_detail.dart';

// Go prikazuva celiot recept - se koristi i kaj detalniot ekran i kaj random receptot
class MealDetailView extends StatelessWidget {
  final MealDetail meal;

  const MealDetailView({super.key, required this.meal});

  Future<void> _openYoutube(BuildContext context) async {
    final uri = Uri.parse(meal.youtube);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Не може да се отвори линкот')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 11,
            child: Image.network(
              meal.thumbnail,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey.shade300,
                child: const Icon(Icons.fastfood, size: 60),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    if (meal.category.isNotEmpty)
                      Chip(
                        avatar: const Icon(Icons.category, size: 18),
                        label: Text(meal.category),
                      ),
                    if (meal.area.isNotEmpty)
                      Chip(
                        avatar: const Icon(Icons.public, size: 18),
                        label: Text(meal.area),
                      ),
                  ],
                ),
                if (meal.youtube.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => _openYoutube(context),
                      icon: const Icon(Icons.play_circle_fill),
                      label: const Text('Гледај на YouTube'),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                Text(
                  'Состојки (${meal.ingredients.length})',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: meal.ingredients
                        .map(
                          (ing) => ListTile(
                            dense: true,
                            leading: Icon(Icons.check_circle, color: primary),
                            title: Text(ing.name),
                            trailing: Text(
                              ing.measure,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Инструкции',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  meal.instructions,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
