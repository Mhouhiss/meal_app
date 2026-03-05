enum Affordability { regular, classic, premium }

class Meal {
  const Meal({
    required this.title,
    required this.id,
    required this.categories,
    required this.imageUrl,
    required this.ingredients,
    required this.description,
    required this.duration,
    required this.affordability,
    required this.price,
    required this.rating,
    required this.details,
  });

  final String title;
  final String id;
  final String imageUrl;
  final String price;
  final List<String> categories;
  final String description;
  final List<String> ingredients;
  final int duration;
  final Affordability affordability;
  final double rating;
  final String details;
}
