import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:top_meals/models/meals.dart';
import 'package:top_meals/providers/favourites_provider.dart';
import 'package:top_meals/widgets/meal_details_icon_info.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:readmore/readmore.dart';

class MealDetailsScreen extends ConsumerWidget {
  const MealDetailsScreen({super.key, required this.meal});

  final Meal meal;

  String get affordableText {
    return meal.affordability.name[0].toUpperCase() +
        meal.affordability.name.substring(1);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favouriteMeals = ref.watch(favouriteMealsProvider);

    final isFavourite = favouriteMeals.contains(meal);

    return Scaffold(
      appBar: AppBar(title: Text(meal.title)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      tag: meal.id,
                      child: FadeInImage(
                        placeholder: MemoryImage(kTransparentImage),
                        image: NetworkImage(meal.imageUrl),
                        width: double.infinity,
                        height: MediaQuery.of(context).size.height * 0.4,
                        fit: BoxFit.cover,
                        imageErrorBuilder: (context, error, stackTrace) =>
                            Container(
                              width: double.infinity,
                              height: MediaQuery.of(context).size.height * 0.4,
                              color: Colors.grey.shade300,
                              child: const Icon(Icons.broken_image, size: 40),
                            ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                MealDetailsIconInfo(
                                  icon: Icons.star,
                                  title: '${meal.rating} Rating',
                                ),
                                const SizedBox(width: 10),
                                MealDetailsIconInfo(
                                  icon: Icons.schedule,
                                  title: '${meal.duration} mins',
                                ),
                                const SizedBox(width: 10),
                                MealDetailsIconInfo(
                                  icon: Icons.sell,
                                  title: affordableText,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Description',
                            style: Theme.of(context).textTheme.displayMedium!
                                .copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                          const SizedBox(height: 12),
                          ReadMoreText(
                            meal.details,
                            trimLines: 4,
                            trimMode: TrimMode.Line,
                            trimCollapsedText: 'read more',
                            trimExpandedText: 'show less',
                            colorClickableText: Theme.of(
                              context,
                            ).colorScheme.primary,
                            style: Theme.of(context).textTheme.displaySmall!
                                .copyWith(color: Colors.black45, fontSize: 24),
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 12.0, right: 12.0, top: 8),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      '₦ ${meal.price}',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(16),
                        ),
                      ),
                      onPressed: () {
                        ref
                            .read(favouriteMealsProvider.notifier)
                            .toggleMealFavouriteStatus(meal);
                      },
                      icon: Icon(
                        isFavourite ? Icons.star : Icons.star_border,
                        size: 20,
                      ),
                      label: Text(
                        isFavourite ? 'Remove' : 'Add to Favourite',
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
