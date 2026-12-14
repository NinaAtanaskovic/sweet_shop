import 'package:flutter/material.dart';

class ViewedProvider with ChangeNotifier {
  // LinkedHashSet čuva redosled - najnovije viđeno ide na vrh
  final List<String> _viewedIds = [];

  List<String> get getViewedIds => _viewedIds;

  void addToViewed(String productId) {
    _viewedIds.remove(productId); // ako je već viđen, pomeri ga na vrh
    _viewedIds.insert(0, productId);
    notifyListeners();
  }

  void clearViewed() {
    _viewedIds.clear();
    notifyListeners();
  }
}