import 'package:flutter/material.dart';
import 'package:top_meals/data/meals_data.dart';
import 'package:top_meals/widgets/category_grid_item.dart';
import 'package:top_meals/models/meals.dart';
import 'package:top_meals/screens/meals.dart';
import 'package:top_meals/models/category.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key, required this.availableMeals});

  final List<Meal> availableMeals;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  void _selectedCategory(Category category) {
    final filteredMeals = widget.availableMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            MealsScreen(title: category.title, meals: filteredMeals),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView(
        padding: EdgeInsets.all(20),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          childAspectRatio: 3 / 2,
        ),
        children: [
          for (final category in availableCategories)
            CategoryGridItem(
              onSelectedCategory: () {
                _selectedCategory(category);
              },
              category: category,
            ),
        ],
      ),
    );
  }
}
