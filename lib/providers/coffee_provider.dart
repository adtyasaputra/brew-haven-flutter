import 'package:flutter/material.dart';
import '../models/coffee_model.dart';

class CoffeeProvider extends ChangeNotifier {
  List<Coffee> items = [];

  void setItems(List<Coffee> newItems) {
    items = newItems;
    notifyListeners();
  }

  void increaseQty(int index) {
    items[index].qty++;
    notifyListeners();
  }

  void decreaseQty(int index) {
    if (items[index].qty > 0) {
      items[index].qty--;
    }

    notifyListeners();
  }

  int get total {
    int sum = 0;

    for (var item in items) {
      sum += item.price * item.qty;
    }

    return sum;
  }
}
