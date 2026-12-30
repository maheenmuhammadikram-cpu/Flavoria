import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

class FavoritesManager extends ChangeNotifier {
  FavoritesManager._();

  static final FavoritesManager instance = FavoritesManager._();

  final List<FoodItem> _favorites = [];

  List<FoodItem> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(FoodItem food) {
    return _favorites.any((item) => item.name == food.name);
  }

  void toggleFavorite(FoodItem food) {
    if (isFavorite(food)) {
      _favorites.removeWhere((item) => item.name == food.name);
    } else {
      _favorites.add(food);
    }

    notifyListeners();
  }

  void removeFavorite(FoodItem food) {
    _favorites.removeWhere((item) => item.name == food.name);
    notifyListeners();
  }
}