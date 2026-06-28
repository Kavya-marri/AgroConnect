import 'package:flutter/material.dart';
import 'weather_screen.dart';
import '../screens/crop_screen.dart';
import 'ai_screen.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  Widget toolCard(
      BuildContext context,
      String title,
      IconData icon,
      Widget screen,
      ) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => screen,
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 50,
                color: Colors.green,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Farmer Tools"),
        backgroundColor: Colors.green,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        children: [
          toolCard(
            context,
            "Weather",
            Icons.cloud,
            const WeatherScreen(),
          ),
          toolCard(
            context,
            "Crop",
            Icons.eco,
            const CropScreen(),
          ),
          toolCard(
            context,
            "AI Assistant",
            Icons.smart_toy,
            const AIScreen(),
          ),
        ],
      ),
    );
  }
}