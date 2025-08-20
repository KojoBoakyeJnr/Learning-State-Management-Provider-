import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  List cartItems = [];

  double? getCartTotal() {
    double cartTotal = 0;
    for (int i = 0; i < cartItems.length; i++) {
      cartTotal = cartTotal + (cartItems[i][1] * cartItems[i][3]);
    }
    return cartTotal;
  }

  void addToCart(
    String itemName,
    int itemPrice,
    String itemID,
    int cartQuantity,
  ) {
    cartItems.add([itemName, itemPrice, itemID, cartQuantity]);
    notifyListeners();
  }

  void removeFromCart(int a) {
    cartItems.removeAt(a);
    notifyListeners();
  }

  void clearCart() {
    cartItems = [];
    notifyListeners();
  }

  void increaseQuantity(a) {
    int index = cartItems.indexWhere((e) => e[2] == a);
    cartItems[index][3] = cartItems[index][3] + 1;

    notifyListeners();
  }

  void decreaseQuantity(a) {
    int index = cartItems.indexWhere((e) => e[2] == a);
    cartItems[index][3] = cartItems[index][3] - 1;
    notifyListeners();
  }
}
