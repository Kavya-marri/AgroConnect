import 'package:flutter/material.dart';
import '../buyer/buyer_home.dart';
import '../buyer/products_screen.dart';
import '../buyer/cart_screen.dart';
import '../buyer/orders_screen.dart';
import '../screens/profile_screen.dart';

class BuyerNavigation extends StatefulWidget {
  const BuyerNavigation({super.key});

  @override
  State<BuyerNavigation> createState() =>
      _BuyerNavigationState();
}

class _BuyerNavigationState extends State<BuyerNavigation> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const BuyerHome(),
    const ProductsScreen(),
    const CartScreen(),
    const OrdersScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: "Products",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}