class Recipe {
  final String id;
  final String name;
  final String image;
  final String instructions;

  Recipe({
    required this.id,
    required this.name,
    required this.image,
    required this.instructions,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'] ?? '',
    );
  }
}