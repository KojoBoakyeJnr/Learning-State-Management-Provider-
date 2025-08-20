import 'package:cartly/cart.dart';
import 'package:cartly/cart_provider.dart';
import 'package:cartly/home.dart';
import 'package:cartly/nav_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => NavProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return Consumer<NavProvider>(
      builder:
          (context, navProvider, child) => MaterialApp(
            home: Consumer<CartProvider>(
              builder:
                  (context, cartProvider, child) => Scaffold(
                    bottomNavigationBar: BottomNavigationBar(
                      onTap: (value) => navProvider.changePage(value),
                      currentIndex: navProvider.pageIndex,
                      selectedItemColor: Colors.teal,
                      unselectedItemColor: const Color.fromARGB(255, 6, 6, 6),
                      elevation: 12,
                      backgroundColor: Colors.white,
                      items: [
                        BottomNavigationBarItem(
                          icon: Icon(Icons.home),
                          label: "Home",
                        ),
                        BottomNavigationBarItem(
                          icon:
                              cartProvider.cartItems.isEmpty
                                  ? Icon(Icons.shopping_cart)
                                  : Badge(
                                    backgroundColor: Colors.red,
                                    label: Text(
                                      cartProvider.cartItems.length.toString(),
                                    ),
                                    child: Icon(Icons.shopping_cart),
                                  ),
                          label: "Cart",
                        ),
                      ],
                    ),
                    body: (navProvider.pageIndex == 0) ? Home() : Cart(),
                  ),
            ),
          ),
    );
  }
}
