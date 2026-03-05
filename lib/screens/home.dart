import 'package:flutter/material.dart';
import 'package:top_meals/widgets/home/header_widget.dart';
import 'package:top_meals/widgets/home/popular_food_widget.dart';
import 'package:top_meals/widgets/home/search_bar_widget.dart';
import 'package:top_meals/widgets/home/special_offer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 10),
                HeaderWidget(),
                const SizedBox(height: 16),
                SearchBarWidget(),
                const SizedBox(height: 22),
                SpecialOffer(),
                const SizedBox(height: 22),
                PopularFoodWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
