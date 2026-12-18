import 'package:flutter/material.dart';

class WishlistProvider with ChangeNotifier {
  final Set<String> _wishlistIds = {};
//set je skup(bez duplikata), a list je lista(ima duplikate)
  Set<String> get getWishlistIds {
    return _wishlistIds;
  }
//kada se klikne na srce
  void addOrRemoveFromWishlist({required String productId}) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    notifyListeners();
  }
//da bi znao dal da oboji srce
  bool isProdInWishlist({required String productId}) {
    return _wishlistIds.contains(productId);
  }
}