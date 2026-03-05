import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:top_meals/models/meals.dart';
import 'package:top_meals/providers/meals_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final filteredMealsProvider = Provider<List<Meal>>((ref) {
  final meals = ref.watch(mealProvider);
  final query = ref.watch(searchQueryProvider);

  if (query.isEmpty) {
    return meals;
  }
  return meals
      .where((meal) => meal.title.toLowerCase().contains(query.toLowerCase()))
      .toList();
});
