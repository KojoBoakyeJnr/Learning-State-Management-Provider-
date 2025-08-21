import 'package:cartly/cart_provider.dart';
import 'package:cartly/cart_total.dart';
import 'package:cartly/item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List itemDetails = [
    ["1", "Bread", 20],
    ["2", "Pasteurized Eggs", 12],
    ["3", "Milk", 15],
    ["4", "Sugar", 10],
    ["5", "Rice", 40],
    ["6", "Tomatoes", 25],
    ["7", "Chicken", 60],
    ["8", "Fish", 55],
    ["9", "Butter", 18],
    ["10", "Cheese", 30],
  ];
  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder:
          (context, CartProvider, child) => Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: Text("Add Items"),
              backgroundColor: Colors.white,
            ),
            body: SafeArea(
              child: Stack(
                alignment: AlignmentDirectional.bottomCenter,
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: itemDetails.length,
                      itemBuilder: (context, index) {
                        return Item(
                          itemName: itemDetails[index][1],
                          itemPrice: itemDetails[index][2],
                          itemID: itemDetails[index][0],
                          isInCart: () {
                            return CartProvider.cartItems.any(
                              (e) => e[2] == itemDetails[index][0],
                            );
                          },
                        );
                      },
                    ),
                  ),
                  (CartProvider.cartItems.isEmpty) ? Container() : CartTotal(),
                ],
              ),
            ),
          ),
    );
  }
}
