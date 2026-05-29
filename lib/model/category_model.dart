import 'package:flutter/material.dart';

class CategoryModel {
  final String name;
  final IconData icon;
  final Color color;
  final int id;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

final List<CategoryModel> categories = [
  CategoryModel(id: 1, name: 'Grocery', icon: Icons.shopping_basket_outlined, color: const Color(0xFFCCFF80)),
  CategoryModel(id: 2, name: 'Work', icon: Icons.work_outline, color: const Color(0xFFFF9680)),
  CategoryModel(id: 3, name: 'Sport', icon: Icons.fitness_center, color: const Color(0xFF80FFFF)),
  CategoryModel(id: 4, name: 'Design', icon: Icons.design_services_outlined, color: const Color(0xFF80FFD9)),
  CategoryModel(id: 5, name: 'University', icon: Icons.school_outlined, color: const Color(0xFF809CFF)),
  CategoryModel(id: 6, name: 'Social', icon: Icons.people_outline, color: const Color(0xFFFF80EB)),
  CategoryModel(id: 7, name: 'Music', icon: Icons.music_note_outlined, color: const Color(0xFFFF8080)),
  CategoryModel(id: 8, name: 'Health', icon: Icons.favorite_border, color: const Color(0xFF80FFA3)),
  CategoryModel(id: 9, name: 'Movie', icon: Icons.movie_outlined, color: const Color(0xFF80D1FF)),
  CategoryModel(id: 10, name: 'Home', icon: Icons.home_outlined, color: const Color(0xFFFF80BD)),
];
