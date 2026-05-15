import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/user_recipe_model.dart';
import '../services/user_recipe_service.dart';


class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ingredientsController = TextEditingController();
  final TextEditingController stepsController = TextEditingController();

  String? imagePath;

  @override
  void dispose() {
    nameController.dispose();
    ingredientsController.dispose();
    stepsController.dispose();
    super.dispose();
  }

  Future<void> takePhoto() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.camera,
    );

    if (image != null) {
      setState(() {
        imagePath = image.path;
      });
    }
  }

  Future<void> saveRecipe() async {
    if (nameController.text.isEmpty ||
        ingredientsController.text.isEmpty ||
        stepsController.text.isEmpty ||
        imagePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields and take a photo'),
        ),
      );
      return;
    }

    final recipe = UserRecipe(
      name: nameController.text.trim(),
      ingredients: ingredientsController.text.trim(),
      steps: stepsController.text.trim(),
      imagePath: imagePath!,
    );

    await UserRecipeService.addRecipe(recipe);
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Recipe saved successfully'),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Recipe'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            imagePath == null
                ? Container(
                    height: 180,
                    width: double.infinity,
                    color: Colors.orange.shade100,
                    child: const Icon(
                      Icons.camera_alt,
                      size: 70,
                      color: Colors.orange,
                    ),
                  )
                : Image.file(
                    File(imagePath!),
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: takePhoto,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Take Recipe Photo'),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Recipe Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: ingredientsController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Ingredients',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: stepsController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Steps',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveRecipe,
              child: const Text('Save Recipe'),
            ),
          ],
        ),
      ),
    );
  }
}