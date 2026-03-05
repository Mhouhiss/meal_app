import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:top_meals/data/meals_data.dart';
import 'package:top_meals/models/meals.dart';

final mealProvider = Provider<List<Meal>>((ref) {
  return availableMeals;
});
