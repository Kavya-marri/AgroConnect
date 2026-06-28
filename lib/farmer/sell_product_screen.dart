import 'package:flutter/material.dart';
import '../shared/marketplace_data.dart';

class SellProductScreen extends StatefulWidget {
  const SellProductScreen({super.key});

  @override
  State<SellProductScreen> createState() =>
      _SellProductScreenState();
}

class _SellProductScreenState
    extends State<SellProductScreen> {
  final TextEditingController quantityController =
  TextEditingController();

  final TextEditingController priceController =
  TextEditingController();

  final TextEditingController locationController =
  TextEditingController();

  String selectedCrop = "Rice";

  final Map<String, String> cropImages = {
    "Rice": "assets/images/rice.jpg",
    "Tomato": "assets/images/tomato.jpg",
  };

  final Map<String, String> suggestedPrices = {
    "Rice": "₹45-50/kg",
    "Tomato": "₹28-35/kg",
  };

  void addProduct() {
    if (quantityController.text.isNotEmpty &&
        priceController.text.isNotEmpty &&
        locationController.text.isNotEmpty) {
      marketplaceProducts.add({
        "name": selectedCrop,
        "price": "₹${priceController.text}/kg",
        "quantity": quantityController.text,
        "location": locationController.text,
        "farmer": "Kavya",
        "image": cropImages[selectedCrop],
        "rating": "4.5",
        "discount": "5% OFF",
        "stock": "${quantityController.text} kg",
        "description":
        "Fresh $selectedCrop directly from farmer.",
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Product Added Successfully 🌾"),
          backgroundColor: Colors.green,
        ),
      );

      quantityController.clear();
      priceController.clear();
      locationController.clear();

      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text("Sell Product"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.asset(
              cropImages[selectedCrop]!,
              height: 120,
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: selectedCrop,
              decoration: InputDecoration(
                labelText: "Select Crop",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              items: ["Rice", "Tomato"]
                  .map(
                    (crop) => DropdownMenuItem(
                  value: crop,
                  child: Text(crop),
                ),
              )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCrop = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  "Suggested Price: ${suggestedPrices[selectedCrop]}",
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Quantity (kg)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Price per kg",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: locationController,
              decoration: InputDecoration(
                labelText: "Location",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.sell),
                label: const Text("Sell Product"),
                onPressed: addProduct,
              ),
            ),
          ],
        ),
      ),
    );
  }
}