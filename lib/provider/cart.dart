import 'package:ecommerceapp/classes/products.dart';
import 'package:flutter/material.dart';

class Cart with ChangeNotifier {
  final List<Products> cartItems = [];

  void addItem(Products product) {
    cartItems.add(product);
    notifyListeners();
  }

  void removeItem(Products product) {
    cartItems.remove(product);
    notifyListeners();
  }

  double get total {
    double sum = 0;
    for (var item in cartItems) {
      sum += item.price;
      sum.truncate();
    }
    return sum;
  }

  int get itemCount => cartItems.length;
}
