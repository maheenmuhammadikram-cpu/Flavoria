
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/order_model.dart';

class OrderManager extends ChangeNotifier {
  OrderManager._();

  static final OrderManager instance = OrderManager._();

  static const String _storageKey = 'flavoria_orders';

  final List<OrderModel> _orders = [];

  List<OrderModel> get orders => List.unmodifiable(_orders);

  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;

  Future<void> loadOrders() async {
    if (_isLoaded) return;

    try {
      final prefs = await SharedPreferences.getInstance();

      final savedOrders = prefs.getStringList(_storageKey) ?? [];

      final loadedOrders = savedOrders.map((savedOrder) {
        final decoded = jsonDecode(savedOrder);

        return OrderModel.fromJson(
          Map<String, dynamic>.from(decoded as Map),
        );
      }).toList();

      loadedOrders.sort(
        (a, b) => b.orderDate.compareTo(a.orderDate),
      );

      _orders
        ..clear()
        ..addAll(loadedOrders);
    } catch (error) {
      debugPrint('ORDER LOAD ERROR: $error');
    }

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> addOrder(OrderModel order) async {
    // Pehle existing orders load honge.
    if (!_isLoaded) {
      await loadOrders();
    }

    final prefs = await SharedPreferences.getInstance();

    final updatedOrders = [
      order,
      ..._orders,
    ];

    final encodedOrders = updatedOrders
        .map((item) => jsonEncode(item.toJson()))
        .toList();

    final saved = await prefs.setStringList(
      _storageKey,
      encodedOrders,
    );

    if (!saved) {
      throw Exception('Could not save order.');
    }

    _orders
      ..clear()
      ..addAll(updatedOrders);

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> clearOrders() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_storageKey);

    _orders.clear();
    _isLoaded = true;

    notifyListeners();
  }
}
