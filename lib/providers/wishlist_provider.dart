import 'package:flutter/material.dart';

class WishlistProvider with ChangeNotifier {
  final Set<String> _wishlistIds = {};

  Set<String> get getWishlistIds {
    return _wishlistIds;
  }

  void addOrRemoveFromWishlist({required String productId}) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    notifyListeners();
  }

  bool isProdInWishlist({required String productId}) {
    return _wishlistIds.contains(productId);
  }
}