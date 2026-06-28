import 'package:flutter/material.dart';

class CropScreen extends StatefulWidget {
  const CropScreen({super.key});

  @override
  State<CropScreen> createState() => _CropScreenState();
}

class _CropScreenState extends State<CropScreen> {
  final TextEditingController nitrogenController =
  TextEditingController();

  final TextEditingController phosphorusController =
  TextEditingController();

  final TextEditingController potassiumController =
  TextEditingController();

  final TextEditingController temperatureController =
  TextEditingController();

  final TextEditingController humidityController =
  TextEditingController();

  final TextEditingController phController =
  TextEditingController();

  String result = "";

  void recommendCrop() {
    double temp =
        double.tryParse(temperatureController.text) ?? 0;
    double humidity =
        double.tryParse(humidityController.text) ?? 0;
    double ph =
        double.tryParse(phController.text) ?? 0;

    setState(() {
      if (temp > 28 && humidity > 70) {
        result = "Recommended Crop: Rice 🌾";
      } else if (ph < 6.5) {
        result = "Recommended Crop: Potato 🥔";
      } else if (temp > 24 && temp < 32) {
        result = "Recommended Crop: Maize 🌽";
      } else {
        result = "Recommended Crop: Wheat 🌱";
      }
    });
  }

  Widget buildTextField(
      String label,
      TextEditingController controller,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text("Crop Recommendation"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildTextField(
              "Nitrogen (N)",
              nitrogenController,
            ),
            buildTextField(
              "Phosphorus (P)",
              phosphorusController,
            ),
            buildTextField(
              "Potassium (K)",
              potassiumController,
            ),
            buildTextField(
              "Temperature (°C)",
              temperatureController,
            ),
            buildTextField(
              "Humidity (%)",
              humidityController,
            ),
            buildTextField(
              "pH Value",
              phController,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                onPressed: recommendCrop,
                child: const Text(
                  "Recommend Crop",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 30),

            if (result.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  result,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}