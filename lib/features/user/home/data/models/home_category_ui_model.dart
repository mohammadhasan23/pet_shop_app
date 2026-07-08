import 'package:flutter/material.dart';

class HomeCategoryUiModel {
  final int id;
  final String title;
  final String imageUrl;
  final IconData icon;

  const HomeCategoryUiModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.icon,
  });

  bool get hasImage => imageUrl.trim().isNotEmpty;
}