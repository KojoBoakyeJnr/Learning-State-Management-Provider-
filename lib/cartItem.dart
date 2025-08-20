import 'package:cartly/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Cartitem extends StatelessWidget {
  String itemName;
  String itemID;
  int itemPrice;
  int cartQuantity;
  Function removeFromCart;
  Cartitem({
    super.key,
    required this.itemName,
    required this.itemPrice,
    required this.removeFromCart,
    required this.cartQuantity,
    required this.itemID,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder:
          (context, cartProvider, child) => Padding(
            padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.teal,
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
                            color: Colors.white,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            removeFromCart();
                          },
                          icon: Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          '$itemPrice Ghs',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(left: 10.0),
                          child:
                              (cartQuantity > 1)
                                  ? GestureDetector(
                                    onTap: () {
                                      cartProvider.decreaseQuantity(itemID);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                          255,
                                          255,
                                          0,
                                          0,
                                        ),
                                        borderRadius: BorderRadius.circular(3),
                                      ),

                                      width: 20,
                                      height: 20,

                                      child: Center(
                                        child: Text(
                                          'x$cartQuantity',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                  : Container(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
    );
  }
}
