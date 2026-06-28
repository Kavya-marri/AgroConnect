import 'package:flutter/material.dart';
import '../shared/marketplace_data.dart';
import 'cart_data.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() =>
      _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String searchText = "";

  List<Map<String, dynamic>> get filteredProducts {
    return marketplaceProducts.where((product) {
      return product["name"]
          .toString()
          .toLowerCase()
          .contains(searchText.toLowerCase());
    }).toList();
  }

  void showProductDetails(
      BuildContext context,
      Map<String, dynamic> product,
      ) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(product["image"], height: 120),
              const SizedBox(height: 20),
              Text(
                product["name"],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(product["price"]),
              Text("⭐ ${product["rating"]}"),
              Text("Farmer: ${product["farmer"]}"),
              Text("Stock: ${product["stock"]}"),
              const SizedBox(height: 12),
              Text(product["description"]),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  cartItems.add(product);
                  Navigator.pop(context);
                },
                child: const Text("Add to Cart"),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = filteredProducts;

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text("Products"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
          ),

          Expanded(
            child: products.isEmpty
                ? const Center(
              child: Text(
                "No matching products 🔍",
                style: TextStyle(fontSize: 22),
              ),
            )
                : GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: products.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.68,
              ),
              itemBuilder: (context, index) {
                final product = products[index];

                return GestureDetector(
                  onTap: () {
                    showProductDetails(
                        context, product);
                  },
                  child: Card(
                    child: Padding(
                      padding:
                      const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment:
                        MainAxisAlignment
                            .spaceEvenly,
                        children: [
                          Image.asset(
                            product["image"],
                            height: 70,
                          ),
                          Text(product["name"]),
                          Text(product["price"]),
                          ElevatedButton(
                            onPressed: () {
                              cartItems.add(
                                  product);
                            },
                            child:
                            const Text("Add"),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}