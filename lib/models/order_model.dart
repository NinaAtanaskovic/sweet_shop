import 'package:sweet_shop/models/product_model.dart';

class OrderModel {
  final String orderId;
  final List<ProductModel> products;
  final double totalPrice;
  final DateTime orderDate;

  OrderModel({
    required this.orderId,
    required this.products,
    required this.totalPrice,
    required this.orderDate,
  });
}