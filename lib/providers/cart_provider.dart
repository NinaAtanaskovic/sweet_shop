import 'package:flutter/material.dart';
import 'package:sweet_shop/models/cart_model.dart';
import 'package:sweet_shop/providers/products_provider.dart';
import 'package:uuid/uuid.dart';

class CartProvider with ChangeNotifier {
  final Map<String, CartModel> _cartItems = {};

  Map<String, CartModel> get getCartItems {
    return _cartItems;
  }

  void addProductToCart({required String productId}) {
    _cartItems.putIfAbsent( //ubaci samo ako ne postoji, ako postoji samo povecaj kolicinu
      productId,
      () => CartModel(cartId: const Uuid().v4(), productId: productId, quantity: 1),
    );
    notifyListeners();
  }

  bool isProdInCart({required String productId}) {
    return _cartItems.containsKey(productId);
  }

  void updateQty({required String productId, required int qty}) {
    if (qty <= 0) {
      removeOneItem(productId: productId);
      return;
    }
    _cartItems.update(
      productId,
      (cartItem) => CartModel(cartId: cartItem.cartId, productId: productId, quantity: qty),
    );
    notifyListeners();
  }

  void removeOneItem({required String productId}) {
    _cartItems.remove(productId);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  double getTotal({required ProductsProvider productsProvider}) {
    double total = 0.0;
    _cartItems.forEach((key, value) {
      final product = productsProvider.findByProductId(value.productId);
      if (product != null) {
        total += product.productPrice * value.quantity;
      }
    });
    return total;
  }

  int getItemsCount() {  //crveni broj na ikoni korpe
    int total = 0;
    _cartItems.forEach((key, value) => total += value.quantity);
    return total;
  }
}