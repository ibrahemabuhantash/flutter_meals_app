import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/meal.dart';
import '../widgets/category_grid_item.dart';
import 'meals_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({
    super.key,
    required this.availableMeals,
    required this.onToggleFavorite,
    required this.isFavorite,
  });

  final List<Meal> availableMeals;
  final void Function(Meal meal) onToggleFavorite;
  final bool Function(Meal meal) isFavorite;

  void _selectCategory(BuildContext context, String id, String title) {
    final categoryMeals = availableMeals
        .where((meal) => meal.categories.contains(id))
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => MealsScreen(
          title: title,
          meals: categoryMeals,
          onToggleFavorite: onToggleFavorite,
          isFavorite: isFavorite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(18),
      itemCount: availableCategories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 18,
        crossAxisSpacing: 18,
        childAspectRatio: 3 / 2,
      ),
      itemBuilder: (context, index) {
        final category = availableCategories[index];
        return CategoryGridItem(
          key: ValueKey(category.id),
          category: category,
          onSelectCategory: () => _selectCategory(
            context,
            category.id,
            category.title,
          ),
        );
      },
    );
  }
}
