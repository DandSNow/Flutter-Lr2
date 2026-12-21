import 'package:flutter/material.dart';

class ImageSources {
  ImageSources._();

  static IconData categoryIcon(String category) {
    switch (category) {
      case 'physics':
        return Icons.science_outlined;
      case 'chemistry':
        return Icons.biotech_outlined;
      case 'medicine':
        return Icons.medical_services_outlined;
      case 'literature':
        return Icons.menu_book_outlined;
      case 'peace':
        return Icons.volunteer_activism_outlined;
      case 'economics':
        return Icons.trending_up;
      default:
        return Icons.emoji_events_outlined;
    }
  }
}
