import 'dart:io';

import 'package:flutter/material.dart';

import '../models/user_recipe_model.dart';
import '../services/user_recipe_service.dart';

class MyRecipesScreen extends StatefulWidget {
  const MyRecipesScreen({super.key});

  @override
  State<MyRecipesScreen> createState() => _MyRecipesScreenState();
}

class _MyRecipesScreenState extends State<MyRecipesScreen> {
  List<UserRecipe> recipes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadRecipes();
  }

  Future<void> loadRecipes() async {
    final savedRecipes = await UserRecipeService.getRecipes();

    if (!mounted) return;

    setState(() {
      recipes = savedRecipes;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Recipes'),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : recipes.isEmpty
              ? const Center(
                  child: Text(
                    'No recipes added yet',
                    style: TextStyle(fontSize: 20),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: recipes.length,
                  itemBuilder: (context, index) {
                    final recipe = recipes[index];

                    return Card(
                      elevation: 4,
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      child: ListTile(
                        leading: Image.file(
                          File(recipe.imagePath),
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                        title: Text(recipe.name),
                        subtitle: Text(recipe.ingredients),
                      ),
                    );
                  },
                ),
    );
  }
}