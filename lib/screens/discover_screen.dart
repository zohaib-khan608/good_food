
import 'package:flutter/material.dart';
import '../widgets/seach_bar_widget.dart';
import '../widgets/category_item.dart';
import '../widgets/cookbook_card.dart';
import '../widgets/recipe_card.dart';
import '../widgets/bottom_nav_bar.dart';
import '../models/recipe.dart';
import 'recipe_detail_screen.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  int _currentIndex = 0;

  final List<Recipe> recipes = [
    Recipe(
      id: '1',
      title: 'Salmon Nigiri Sushi',
      imageUrl: 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351',
      category: 'Sushi',
      timeMinutes: 25,
      servings: 2,
      difficulty: 'Easy',
      description: 'Classic Japanese dish made with hand-pressed sushi rice topped with fresh salmon.',
    ),
    Recipe(
      id: '2',
      title: 'Crispy Chicken Street Tacos',
      imageUrl: 'https://images.unsplash.com/photo-1565299585323-38d6b0865b47',
      category: 'Chicken',
      timeMinutes: 30,
      servings: 4,
      difficulty: 'Medium',
      description: 'Crispy chicken tacos with fresh salsa and creamy sauce.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Discover',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Search
              const SearchBarWidget(),
              const SizedBox(height: 24),

              // Browse by category
              const Text(
                'Browse by category',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryItem(title: 'Sushi', icon: Icons.set_meal),
                    SizedBox(width: 16),
                    CategoryItem(title: 'Lasagna', icon: Icons.dinner_dining),
                    SizedBox(width: 16),
                    CategoryItem(title: 'Salad', icon: Icons.eco),
                    SizedBox(width: 16),
                    CategoryItem(title: 'Pasta', icon: Icons.ramen_dining),
                    SizedBox(width: 16),
                    CategoryItem(title: 'Chicken', icon: Icons.kebab_dining),
                    SizedBox(width: 16),
                    CategoryItem(title: 'Donut', icon: Icons.cake),
                    SizedBox(width: 16),
                    CategoryItem(title: 'More', icon: Icons.more_horiz),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Top cookbooks
              const Text(
                'Top cookbooks',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CookbookCard(
                      title: 'Delizia Italian nights',
                      subtitle: 'Italian cuisine',
                      imageUrl: 'https://images.unsplash.com/photo-1551183053-bf91a1d81141',
                      recipeCount: 12,
                    ),
                    CookbookCard(
                      title: 'Sweet Tooth Club',
                      subtitle: 'Desserts',
                      imageUrl: 'https://images.unsplash.com/photo-1488477181946-6428a0291777',
                      recipeCount: 18,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Popular recipes
              const Text(
                'Popular Recipes',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 14),
              ...recipes.map((recipe) => RecipeCard(
                recipe: recipe,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RecipeDetailScreen(recipe: recipe),
                    ),
                  );
                },
              )),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}
