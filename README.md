# 🌾 AgroConnect

AgroConnect is a smart agriculture marketplace and AI assistant mobile application developed using Flutter. The platform connects farmers directly with buyers, reducing middlemen and improving profitability for farmers while enabling buyers to purchase fresh products directly from farms.

---

## 📱 Project Overview

Agriculture plays a major role in the economy, but farmers often face challenges such as:

* Low profits due to middlemen
* Limited market access
* Lack of crop guidance
* Unpredictable weather conditions
* Late disease detection

AgroConnect addresses these issues through a digital marketplace combined with AI-powered farming assistance.

---

## ✨ Features

### 👨‍🌾 Farmer Module

* Farmer login/signup
* Sell products directly in marketplace
* Add crop details
* Smart price suggestions
* Crop recommendation support
* Weather guidance
* AI chatbot assistance

### 🛒 Buyer Module

* Buyer login/signup
* Browse available crops/products
* Search products
* View product details
* Add to cart
* Checkout system
* Order tracking

### 🤖 AI Assistant

Agro AI Assistant helps farmers with:

* Crop guidance
* Fertilizer recommendations
* Soil-based crop suggestions
* Disease diagnosis by symptoms
* Weather precautions
* Irrigation guidance

Example queries:

* Which crop grows in black soil?
* Fertilizer for rice
* My crop has yellow leaves
* Weather advice for pesticide spraying

---

## 🛠 Tech Stack

### Frontend

* Flutter
* Dart
* Material UI

### State Management

* Stateful Widgets
* Shared Local Data Structures

### AI Module

* Rule-based intelligent chatbot

### Storage

* Local in-memory storage (Current Version)

---

## 📂 Project Structure

```bash
lib/
│
├── buyer/
│   ├── buyer_home.dart
│   ├── products_screen.dart
│   ├── cart_screen.dart
│   └── orders_screen.dart
│
├── farmer/
│   ├── farmer_navigation.dart
│   ├── sell_product_screen.dart
│   └── crop_screen.dart
│
├── screens/
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── role_selection_screen.dart
│   ├── splash_screen.dart
│   └── ai_screen.dart
│
├── shared/
│   └── marketplace_data.dart
```

---

## 🚀 Installation

### Prerequisites

Install:

* Flutter SDK
* Android Studio / VS Code
* Android Emulator or Physical Device

### Clone Repository

```bash
git clone https://github.com/Kavya-marri/agroconnect_flutter.git
```

### Move into project

```bash
cd agroconnect_flutter
```

### Install dependencies

```bash
flutter pub get
```

### Run app

```bash
flutter run
```

---

## 📸 Screens

* Splash Screen
* Login / Signup
* Role Selection
* Farmer Dashboard
* Buyer Dashboard
* Product Marketplace
* Cart
* Orders
* AI Chatbot

---

## Challenges Faced

During development, major challenges included:

* Flutter navigation between multiple modules
* Managing shared marketplace data
* Cart state updates
* UI consistency
* Designing AI chatbot logic
* Handling product data between buyer and farmer modules

---

## Future Enhancements

Future improvements include:

* Firebase database integration
* Real-time market prices
* Online payments
* Machine learning disease detection using crop images
* Live AI chatbot using Gemini/OpenAI APIs
* Voice-based farming assistant

---

## 🎯 Objective

The main goal of AgroConnect is to empower farmers with technology, improve agricultural productivity, and create direct digital connections between farmers and buyers.

---

## 👩‍💻 Developer

**Kavya Lakshmi Marri**
Flutter Developer | AIML Student

---

## 📜 License

This project is developed for academic and educational purposes.
