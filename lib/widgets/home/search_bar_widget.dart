import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:top_meals/providers/search_query_provider.dart';
import 'package:top_meals/screens/meals.dart';

class SearchBarWidget extends ConsumerStatefulWidget {
  const SearchBarWidget({super.key});

  @override
  ConsumerState<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends ConsumerState<SearchBarWidget> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _searchController,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.search, size: 20),
        hintText: 'Search your favourite Meals',
        hintStyle: TextStyle(fontSize: 18),
        filled: true,
        fillColor: Colors.black12.withValues(alpha: 0.1),
        contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: (value) {
        ref.read(searchQueryProvider.notifier).state = value;
      },
      onSubmitted: (_) {
        final filteredMeals = ref.read(filteredMealsProvider);
        final query = ref.read(searchQueryProvider).trim();
        if (query.isEmpty) {
          return;
        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                MealsScreen(title: 'Results for $query', meals: filteredMeals),
          ),
        );
        _searchController.clear();
        ref.read(searchQueryProvider.notifier).state = '';
      },
    );
  }
}
