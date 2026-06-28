import 'package:flutter/material.dart';

class AIScreen extends StatefulWidget {
  const AIScreen({super.key});

  @override
  State<AIScreen> createState() => _AIScreenState();
}

class _AIScreenState extends State<AIScreen> {
  final TextEditingController controller = TextEditingController();

  List<Map<String, String>> messages = [
    {
      "sender": "ai",
      "text":
      "Hello Farmer 👋 Ask me anything about crops, fertilizer, irrigation, soil, pests, or weather."
    }
  ];

  bool isTyping = false;

  String getAIResponse(String question) {
    question = question.toLowerCase();

    if (question.contains("rice")) {
      return "🌾 Rice grows best at 20–35°C with high humidity and sufficient irrigation.";
    }

    if (question.contains("tomato")) {
      return "🍅 Tomato grows well in fertile soil with moderate watering and good sunlight.";
    }

    if (question.contains("corn") || question.contains("maize")) {
      return "🌽 Corn needs fertile soil, full sunlight, and regular watering during flowering.";
    }

    if (question.contains("fertilizer")) {
      return "🧪 Use fertilizer after soil testing. Balanced NPK improves crop growth.";
    }

    if (question.contains("water") ||
        question.contains("irrigation")) {
      return "💧 Irrigate crops early morning or evening to reduce water loss.";
    }

    if (question.contains("weather")) {
      return "🌦 Avoid pesticide spraying before rain. Check weather forecast daily.";
    }

    if (question.contains("disease")) {
      return "🌿 Check leaves regularly for yellowing, spots, or fungal growth.";
    }

    if (question.contains("soil")) {
      return "🌱 Healthy soil contains nutrients, organic matter, and good drainage.";
    }

    if (question.contains("hello") ||
        question.contains("hi")) {
      return "👋 Hello! I am Agro AI Assistant. Ask me anything related to farming.";
    }

    if (question.contains("black soil")) {
      return "🌱 Black soil is suitable for cotton, groundnut, sunflower, and soybean.";
    }

    if (question.contains("red soil")) {
      return "🌾 Red soil supports groundnut, millets, pulses, and tobacco.";
    }

    if (question.contains("clay soil")) {
      return "🌿 Clay soil is suitable for rice and leafy vegetables due to high water retention.";
    }

    if (question.contains("fertilizer for rice")) {
      return "🧪 For rice, Urea, DAP, and Potash are commonly used based on soil conditions.";
    }

    if (question.contains("fertilizer for tomato")) {
      return "🍅 Tomatoes benefit from NPK fertilizer and calcium supplements.";
    }

    if (question.contains("yellow leaves")) {
      return "🍂 Yellow leaves may indicate nitrogen deficiency, overwatering, or disease.";
    }

    if (question.contains("leaf spots")) {
      return "🦠 Leaf spots may indicate fungal infection. Remove affected leaves and apply fungicide.";
    }

    if (question.contains("wilting")) {
      return "🥀 Wilting may occur due to root rot, water stress, or bacterial infection.";
    }

    return "🤖 I can help with crops, fertilizer, irrigation, weather, and diseases. Please ask a farming-related question.";
  }

  void sendMessage([String? presetText]) {
    String text = presetText ?? controller.text.trim();

    if (text.isEmpty) return;

    setState(() {
      messages.add({
        "sender": "user",
        "text": text,
      });
      isTyping = true;
    });

    controller.clear();

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        isTyping = false;
        messages.add({
          "sender": "ai",
          "text": getAIResponse(text),
        });
      });
    });
  }

  Widget chatBubble(String sender, String text) {
    bool isUser = sender == "user";

    return Row(
      mainAxisAlignment:
      isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isUser)
          const CircleAvatar(
            radius: 18,
            backgroundColor: Colors.green,
            child: Icon(
              Icons.smart_toy,
              color: Colors.white,
              size: 20,
            ),
          ),

        Flexible(
          child: Container(
            margin: const EdgeInsets.symmetric(
              vertical: 6,
              horizontal: 8,
            ),
            padding: const EdgeInsets.all(14),
            constraints: const BoxConstraints(maxWidth: 280),
            decoration: BoxDecoration(
              color: isUser
                  ? Colors.green.shade600
                  : Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 4,
                )
              ],
            ),
            child: Text(
              text,
              style: TextStyle(
                color: isUser ? Colors.white : Colors.black,
                fontSize: 15,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget suggestionChip(String text) {
    return ActionChip(
      label: Text(text),
      backgroundColor: Colors.green.shade100,
      onPressed: () {
        sendMessage(text);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text("AI Assistant"),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                suggestionChip("Rice farming"),
                suggestionChip("Weather"),
                suggestionChip("Black soil crops"),
                suggestionChip("Yellow leaves"),
                suggestionChip("Fertilizer"),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return chatBubble(
                  messages[index]["sender"]!,
                  messages[index]["text"]!,
                );
              },
            ),
          ),

          if (isTyping)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text(
                "AI is typing...",
                style: TextStyle(
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),

          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Ask farming question...",
                      filled: true,
                      fillColor: Colors.green.shade50,
                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                    ),
                    onSubmitted: (_) => sendMessage(),
                  ),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  mini: true,
                  backgroundColor: Colors.green,
                  onPressed: sendMessage,
                  child: const Icon(Icons.send),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}