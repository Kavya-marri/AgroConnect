import 'package:flutter/material.dart';
import 'cart_data.dart';
import 'orders_data.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final Map<int, int> quantities = {};

  int getPrice(String price) {
    String cleaned =
    price.replaceAll("₹", "").replaceAll("/kg", "");
    return int.parse(cleaned);
  }

  int totalPrice() {
    int total = 0;

    for (int i = 0; i < cartItems.length; i++) {
      final item = cartItems[i];
      int quantity = quantities[i] ?? 1;
      total += getPrice(item["price"]) * quantity;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text("Cart"),
      ),
      body: cartItems.isEmpty
          ? const Center(
        child: Text(
          "Cart is Empty 🛒",
          style: TextStyle(fontSize: 22),
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                quantities[index] ??= 1;

                return Card(
                  margin: const EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          height: 70,
                          width: 70,
                          padding:
                          const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color:
                            Colors.green.shade50,
                            borderRadius:
                            BorderRadius
                                .circular(16),
                          ),
                          child: Image.asset(
                            item["image"],
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Text(
                                item["name"],
                                style:
                                const TextStyle(
                                  fontSize: 18,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                              Text(item["price"]),

                              const SizedBox(
                                  height: 8),

                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        if (quantities[
                                        index]! >
                                            1) {
                                          quantities[
                                          index] =
                                              quantities[
                                              index]! -
                                                  1;
                                        }
                                      });
                                    },
                                    icon: const Icon(
                                        Icons.remove),
                                  ),
                                  Text(
                                    quantities[index]
                                        .toString(),
                                    style:
                                    const TextStyle(
                                      fontSize: 18,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        quantities[
                                        index] =
                                            quantities[
                                            index]! +
                                                1;
                                      });
                                    },
                                    icon: const Icon(
                                        Icons.add),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            setState(() {
                              cartItems.removeAt(
                                  index);
                              quantities
                                  .remove(index);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  "Total: ₹${totalPrice()}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      for (var item in cartItems) {
                        orders.add({
                          ...item,
                          "status": "Processing",
                        });
                      }

                      cartItems.clear();
                      quantities.clear();

                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                              "Order placed successfully!"),
                        ),
                      );

                      setState(() {});
                    },
                    child:
                    const Text("Checkout"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}