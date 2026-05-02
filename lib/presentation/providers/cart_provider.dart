import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  List<Map<String, dynamic>> items = [];

  void addItem(Map<String, dynamic> item) {
    items.add(item);
    notifyListeners();
  }

  void removeItem(Map<String, dynamic> item) {
    items.remove(item);
    notifyListeners();
  }

  double get total => items.fold(0, (sum, item) => sum + item['price']);
}
