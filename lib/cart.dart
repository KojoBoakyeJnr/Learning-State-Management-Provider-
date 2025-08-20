import 'package:cartly/cartItem.dart';
import 'package:cartly/cart_provider.dart';
import 'package:cartly/cart_total.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder:
          (context, cartProvider, child) => Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: Text("Cart"),
              backgroundColor: Colors.white,
              leading: GestureDetector(
                onTap: () {
                  cartProvider.clearCart();
                },
                child: Icon(Icons.delete, color: Colors.red),
              ),
            ),
            body: SafeArea(
              child: Stack(
                alignment: AlignmentDirectional.bottomCenter,
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: cartProvider.cartItems.length,

                      itemBuilder: (context, index) {
                        return Cartitem(
                          itemName: cartProvider.cartItems[index][0],
                          itemPrice: cartProvider.cartItems[index][1],
                          cartQuantity: cartProvider.cartItems[index][3],
                          itemID: cartProvider.cartItems[index][2],
                          removeFromCart:
                              () => cartProvider.removeFromCart(index),
                        );
                      },
                    ),
                  ),
                  (cartProvider.cartItems.isEmpty) ? Container() : CartTotal(),
                ],
              ),
            ),
          ),
    );
  }
}
