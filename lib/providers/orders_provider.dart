import 'package:flutter/material.dart';
import 'package:sweet_shop/models/order_model.dart';
import 'package:sweet_shop/models/product_model.dart';
import 'package:uuid/uuid.dart';

class OrdersProvider with ChangeNotifier {
  final List<OrderModel> _orders = [];

  List<OrderModel> get orders => _orders.reversed.toList();

  void placeOrder({required List<ProductModel> products, required double totalPrice}) {
    _orders.add(
      OrderModel(
        orderId: const Uuid().v4(),
        products: products,
        totalPrice: totalPrice,
        orderDate: DateTime.now(),
      ),
    );
    notifyListeners();
  }
}