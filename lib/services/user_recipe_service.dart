import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_recipe_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserRecipeService {
  static String get recipesKey {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return 'user_recipes_guest';
    }

    return 'user_recipes_${user.uid}';
  }

  static Future<List<UserRecipe>> getRecipes() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> recipesJson =
        prefs.getStringList(recipesKey) ?? [];

    return recipesJson
        .map(
          (recipe) => UserRecipe.fromJson(
            jsonDecode(recipe),
          ),
        )
        .toList();
  }

  static Future<void> addRecipe(UserRecipe recipe) async {
    final prefs = await SharedPreferences.getInstance();

    final recipes = await getRecipes();

    recipes.add(recipe);

    final recipesJson = recipes
        .map((recipe) => jsonEncode(recipe.toJson()))
        .toList();

    await prefs.setStringList(recipesKey, recipesJson);
  }
}