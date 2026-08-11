class Recipe {
  final String id;
  final String title;
  final String imageUrl;
  final String category;
  final int timeMinutes;
  final int servings;
  final String difficulty;
  final String description;

  Recipe({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.category,
    required this.timeMinutes,
    required this.servings,
    required this.difficulty,
    required this.description,
  });
}