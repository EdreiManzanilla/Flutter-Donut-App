// providers/cart_provider.dart
import 'package:flutter/foundation.dart';
import '../models/donut.dart';


class CartItem {
final String id; // donut id
final String title;
final double price;
int quantity;
final String image;

CartItem({
required this.id,
required this.title,
required this.price,
required this.quantity,
required this.image,
});
}


class CartProvider with ChangeNotifier {
final Map<String, CartItem> _items = {};


Map<String, CartItem> get items => {..._items};


int get totalItems => _items.values.fold(0, (sum, item) => sum + item.quantity);


double get totalAmount => _items.values
.fold(0.0, (sum, item) => sum + (item.price * item.quantity));


void addItem(Donut donut) {
if (_items.containsKey(donut.id)) {
_items[donut.id]!.quantity += 1;
} else {
_items.putIfAbsent(
donut.id,
() => CartItem(
id: donut.id,
title: donut.name,
price: donut.price,
quantity: 1,
image: donut.image,
),
);
}
notifyListeners();
}


void removeSingleItem(String id) {
if (!_items.containsKey(id)) return;
if (_items[id]!.quantity > 1) {
_items[id]!.quantity -= 1;
} else {
_items.remove(id);
}
notifyListeners();
}


void removeItem(String id) {
_items.remove(id);
notifyListeners();
}


void clear() {
_items.clear();
notifyListeners();
}
  void incrementItem(String id) {
    if (_items.containsKey(id)) {
      _items[id]!.quantity += 1;
      notifyListeners();
    }
  }

  void decrementItem(String id) {
    removeSingleItem(id);
  }
}
