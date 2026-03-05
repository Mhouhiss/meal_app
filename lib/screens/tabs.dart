import 'package:flutter/material.dart';
import 'package:top_meals/providers/favourites_provider.dart';
import 'package:top_meals/screens/home.dart';
import 'package:top_meals/screens/categories.dart';
import 'package:top_meals/providers/meals_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:top_meals/screens/meals.dart';

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int _selectedIndex = 0;

  void _onItemTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final availableMeals = ref.watch(mealProvider);

    Widget activeScreen = HomeScreen();
    String activeScreenTitle = 'Top Meal';

    if (_selectedIndex == 1) {
      activeScreen = CategoriesScreen(availableMeals: availableMeals);
      activeScreenTitle = 'Categories';
    } else {
      if (_selectedIndex == 2) {
        final favouriteMeals = ref.watch(favouriteMealsProvider);
        activeScreen = MealsScreen(meals: favouriteMeals);
        activeScreenTitle = 'Favourites';
      }
    }

    return Scaffold(
      appBar: _selectedIndex == 0
          ? null
          : AppBar(title: Text(activeScreenTitle)),
      body: activeScreen,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        selectedItemColor: Theme.of(context).colorScheme.onPrimary,
        unselectedItemColor: Colors.white60,
        currentIndex: _selectedIndex,
        onTap: _onItemTap,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view_rounded),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_outline),
            activeIcon: Icon(Icons.star),
            label: 'Favourites',
          ),
        ],
      ),
    );
  }
}
