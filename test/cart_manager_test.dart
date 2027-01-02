import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flavoria/cart_manager.dart';
import 'package:flavoria/screens/home_screen.dart';

void main() {
  final cart = CartManager.instance;

  final food = FoodItem(
    name: 'Test Burger',
    category: 'Burgers',
    description: 'Test food item',
    price: 500,
    rating: 4.5,
    imageUrl: '',
    icon: Icons.fastfood,
  );

  setUp(() {
    cart.clearCart();
  });

  group('CartManager Unit Tests', () {
    test('Add item to cart', () {
      cart.addItem(food);

      expect(cart.items.length, 1);
      expect(cart.itemCount, 1);
    });

    test('Adding same item increases quantity', () {
      cart.addItem(food);
      cart.addItem(food);

      expect(cart.itemCount, 2);
      expect(cart.items.first.quantity, 2);
    });

    test('Calculate total price correctly', () {
      cart.addItem(food);
      cart.addItem(food);

      expect(cart.totalPrice, 1000);
    });

    test('Increase item quantity', () {
      cart.addItem(food);
      cart.increaseQuantity(cart.items.first);

      expect(cart.itemCount, 2);
    });

    test('Decrease item quantity', () {
      cart.addItem(food);
      cart.addItem(food);

      cart.decreaseQuantity(cart.items.first);

      expect(cart.itemCount, 1);
    });

    test('Remove item from cart', () {
      cart.addItem(food);
      cart.removeItem(cart.items.first);

      expect(cart.items, isEmpty);
    });

    test('Clear entire cart', () {
      cart.addItem(food);
      cart.clearCart();

      expect(cart.items, isEmpty);
      expect(cart.totalPrice, 0);
    });
  });
}
