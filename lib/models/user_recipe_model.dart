class UserRecipe {
  final String name;
  final String ingredients;
  final String steps;
  final String imagePath;

  UserRecipe({
    required this.name,
    required this.ingredients,
    required this.steps,
    required this.imagePath,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'ingredients': ingredients,
      'steps': steps,
      'imagePath': imagePath,
    };
  }

  factory UserRecipe.fromJson(Map<String, dynamic> json) {
    return UserRecipe(
      name: json['name'],
      ingredients: json['ingredients'],
      steps: json['steps'],
      imagePath: json['imagePath'],
    );
  }
}