import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flavoria/favorites_manager.dart';
import 'package:flavoria/screens/home_screen.dart';

void main() {
  final favorites = FavoritesManager.instance;

  final food = FoodItem(
    name: 'Test Pizza',
    category: 'Pizza',
    description: 'Test food item',
    price: 800,
    rating: 4.8,
    imageUrl: '',
    icon: Icons.local_pizza,
  );

  setUp(() {
    for (final item in favorites.favorites.toList()) {
      favorites.removeFavorite(item);
    }
  });

  group('FavoritesManager Unit Tests', () {
    test('Add food to favorites', () {
      favorites.toggleFavorite(food);

      expect(favorites.favorites.length, 1);
      expect(favorites.isFavorite(food), true);
    });

    test('Remove food using toggleFavorite', () {
      favorites.toggleFavorite(food);
      favorites.toggleFavorite(food);

      expect(favorites.isFavorite(food), false);
      expect(favorites.favorites, isEmpty);
    });

    test('Remove favorite directly', () {
      favorites.toggleFavorite(food);
      favorites.removeFavorite(food);

      expect(favorites.favorites, isEmpty);
    });
  });
}
