import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/menu_item.dart';
import '../data/static_data.dart';

class OrderProvider with ChangeNotifier {
  List<Order> _orders = [];
  List<OrderItem> _currentOrderItems = [];
  bool _isLoading = false;
  String? _error;

  List<Order> get orders => _orders;
  List<OrderItem> get currentOrderItems => _currentOrderItems;
  bool get isLoading => _isLoading;
  String? get error => _error;

  double get currentOrderTotal =>
      _currentOrderItems.fold(0, (sum, item) => sum + item.totalPrice);

  int get currentOrderItemCount =>
      _currentOrderItems.fold(0, (sum, item) => sum + item.quantity);

  OrderProvider() {
    loadOrders();
  }

  Future<void> loadOrders() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    _orders = StaticData.getSampleOrders();

    _isLoading = false;
    notifyListeners();
  }

  void addToOrder(MenuItem menuItem, int quantity) {
    if (quantity < 1) return;

    final existingIndex = _currentOrderItems
        .indexWhere((item) => item.menuItem.id == menuItem.id);

    if (existingIndex != -1) {
      final existingItem = _currentOrderItems[existingIndex];
      _currentOrderItems[existingIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + quantity,
      );
    } else {
      _currentOrderItems.add(OrderItem(
        menuItem: menuItem,
        quantity: quantity,
      ));
    }

    notifyListeners();
  }

  void updateQuantity(String menuItemId, int quantity) {
    if (quantity < 1) {
      removeFromOrder(menuItemId);
      return;
    }

    final index = _currentOrderItems
        .indexWhere((item) => item.menuItem.id == menuItemId);

    if (index != -1) {
      _currentOrderItems[index] = _currentOrderItems[index].copyWith(
        quantity: quantity,
      );
      notifyListeners();
    }
  }

  void removeFromOrder(String menuItemId) {
    _currentOrderItems.removeWhere((item) => item.menuItem.id == menuItemId);
    notifyListeners();
  }

  Future<bool> placeOrder({String? specialInstructions}) async {
    if (_currentOrderItems.isEmpty) {
      _error = 'Your order is empty';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    final newOrder = Order(
      id: 'ORD${DateTime.now().millisecondsSinceEpoch}',
      items: List.from(_currentOrderItems),
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
      specialInstructions: specialInstructions,
    );

    _orders.insert(0, newOrder);
    _currentOrderItems.clear();

    _isLoading = false;
    notifyListeners();
    return true;
  }

  void clearCurrentOrder() {
    _currentOrderItems.clear();
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  int getItemQuantityInOrder(String menuItemId) {
    final item = _currentOrderItems
        .where((item) => item.menuItem.id == menuItemId)
        .toList();
    return item.isNotEmpty ? item.first.quantity : 0;
  }
}