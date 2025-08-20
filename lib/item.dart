import 'package:cartly/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Item extends StatelessWidget {
  String itemName;
  int itemPrice;
  String itemID;
  int cartQuantity;

  final bool Function() isInCart;
  Item({
    super.key,
    required this.itemName,
    required this.itemPrice,
    required this.itemID,
    required this.isInCart,
    this.cartQuantity = 0,
  });

  @override
  Widget build(BuildContext context) {
    final inCart = isInCart();
    return Consumer<CartProvider>(
      builder:
          (context, cartProvider, child) => Padding(
            padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
            child: Container(
              decoration: BoxDecoration(
                color: inCart ? Colors.teal[200] : Colors.teal[50],
                borderRadius: BorderRadius.circular(10),
              ),

              height: 90,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          itemName,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            if (inCart) {
                              cartProvider.increaseQuantity(itemID);
                            } else {
                              cartProvider.addToCart(
                                itemName,
                                itemPrice,
                                itemID,
                                cartQuantity = 1,
                              );
                            }
                          },
                          icon: Icon(Icons.shopping_cart, color: Colors.teal),
                        ),
                      ],
                    ),
                    Text(
                      '$itemPrice Ghs',
                      style: TextStyle(color: Colors.teal),
                    ),
                  ],
                ),
              ),
            ),
          ),
    );
  }
}
