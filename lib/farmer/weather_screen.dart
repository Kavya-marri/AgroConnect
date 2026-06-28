import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  String city = "Vijayawada";

  double temp = 0;
  int humidity = 0;
  double wind = 0;
  String description = "";
  String icon = "";

  final String apiKey = "b042dfc83502b1fa0f942b8b10191a1c";

  Future<void> fetchWeather() async {
    final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      setState(() {
        temp = data["main"]["temp"];
        humidity = data["main"]["humidity"];
        wind = data["wind"]["speed"].toDouble();
        description = data["weather"][0]["description"];
        icon = data["weather"][0]["icon"];
      });
    }
  }

  String farmingTip() {
    if (description.contains("rain")) {
      return "Avoid pesticide spraying today.";
    } else if (temp > 35) {
      return "Increase irrigation frequency.";
    } else if (humidity > 80) {
      return "Monitor fungal diseases.";
    }
    return "Good weather for farming.";
  }

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButton<String>(
              value: city,
              isExpanded: true,
              items: [
                "Vijayawada",
                "Hyderabad",
                "Mumbai",
                "Delhi"
              ].map((cityName) {
                return DropdownMenuItem(
                  value: cityName,
                  child: Text(cityName),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  city = value!;
                });
                fetchWeather();
              },
            ),

            const SizedBox(height: 30),

            if (icon.isNotEmpty)
              Image.network(
                "https://openweathermap.org/img/wn/$icon@2x.png",
                width: 100,
              ),

            Text(
              "${temp.toStringAsFixed(1)}°C",
              style: const TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(description),

            const SizedBox(height: 30),

            Card(
              child: ListTile(
                title: Text("Humidity"),
                trailing: Text("$humidity%"),
              ),
            ),

            Card(
              child: ListTile(
                title: Text("Wind Speed"),
                trailing: Text("$wind m/s"),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: Colors.green.shade100,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "🌾 ${farmingTip()}",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}