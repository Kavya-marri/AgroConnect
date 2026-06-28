import 'package:flutter/material.dart';

class CropPriceScreen extends StatelessWidget {
  const CropPriceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cropPrices = [
      {
        "crop": "Rice",
        "price": "₹48/kg",
        "demand": "High 🔥",
        "suggested": "₹50/kg",
      },
      {
        "crop": "Tomato",
        "price": "₹32/kg",
        "demand": "Medium",
        "suggested": "₹34/kg",
      },
      {
        "crop": "Corn",
        "price": "₹28/kg",
        "demand": "High 🔥",
        "suggested": "₹30/kg",
      },
      {
        "crop": "Wheat",
        "price": "₹42/kg",
        "demand": "Low",
        "suggested": "₹40/kg",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text("Market Rates"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cropPrices.length,
        itemBuilder: (context, index) {
          final crop = cropPrices[index];

          return Card(
            elevation: 5,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    crop["crop"]!,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "Current Rate: ${crop["price"]}",
                    style: const TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Demand: ${crop["demand"]}",
                    style: const TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Suggested Price: ${crop["suggested"]}",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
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