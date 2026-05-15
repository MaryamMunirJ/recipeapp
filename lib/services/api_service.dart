import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe_model.dart';

class ApiService {
  static Future<List<Recipe>> fetchRecipes() async {
    final url =
        Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      List meals = data['meals'] ?? [];

      return meals.map((meal) => Recipe.fromJson(meal)).toList();
    } else {
      throw Exception('Failed to load recipes');
    }
  }
}