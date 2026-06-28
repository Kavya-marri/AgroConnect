import 'package:flutter/material.dart';
import 'orders_data.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  Color statusColor(String status) {
    switch (status) {
      case "Processing":
        return Colors.orange;
      case "Shipped":
        return Colors.blue;
      case "Delivered":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  IconData statusIcon(String status) {
    switch (status) {
      case "Processing":
        return Icons.access_time;
      case "Shipped":
        return Icons.local_shipping;
      case "Delivered":
        return Icons.check_circle;
      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text("Orders"),
      ),
      body: orders.isEmpty
          ? const Center(
        child: Text(
          "No Orders Yet 📦",
          style: TextStyle(fontSize: 22),
        ),
      )
          : ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          final status = order["status"];

          return Card(
            margin: const EdgeInsets.all(12),
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    height: 75,
                    width: 75,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius:
                      BorderRadius.circular(16),
                    ),
                    child: Image.asset(
                      order["image"],
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          order["name"],
                          style:
                          const TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          order["price"],
                          style:
                          const TextStyle(
                            color: Colors.green,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Container(
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color:
                            statusColor(status),
                            borderRadius:
                            BorderRadius
                                .circular(20),
                          ),
                          child: Text(
                            status,
                            style:
                            const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Ordered: 28 Jun 2026",
                          style:
                          const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Icon(
                    statusIcon(status),
                    color: statusColor(status),
                    size: 30,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}