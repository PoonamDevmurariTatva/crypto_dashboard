# crypto_dashboard

Overview

Crypto Dashboard is a Flutter application designed to provide an elegant, multiplatform dashboard interface for cryptocurrency tracking.  
This repository currently includes the base Flutter project setup. You can extend it further with charts, APIs, real-time updates, and more.

---

## 🎯 Features (Planned)

- 📊 Crypto market overview
- 🔄 Real-time price updates
- 🧮 Portfolio tracking
- 📈 Interactive charts
- 🌙 Light & Dark theme
- 🌐 Multi-platform support (Android, iOS, Web, Desktop)

---

## 🗂️ Project Structure

crypto_dashboard/
│
├── android/ # Android-specific files
├── ios/ # iOS-specific configuration
├── linux/ # Linux support
├── macos/ # macOS support
├── web/ # Web build files
├── windows/ # Windows support
│
├── lib/ # Main application code
│ ├── main.dart # App entry point
│ └── ... # Add UI screens, widgets, logic here
│
└── pubspec.yaml # App metadata & dependencies

yaml
Copy code

---

## ▶️ Getting Started

### **1. Prerequisites**

Make sure Flutter is installed:

```sh
flutter --version
If not installed, follow Flutter’s setup guide:
https://docs.flutter.dev/get-started/install

2. Clone the Repository
sh
Copy code
git clone https://github.com/PoonamDevmurariTatva/crypto_dashboard.git
cd crypto_dashboard
3. Install Dependencies
sh
Copy code
flutter pub get
4. Run the App
To run on a connected device or emulator:

sh
Copy code
flutter run
To run on Chrome (Web):

sh
Copy code
flutter run -d chrome
🧩 Adding Crypto APIs (Optional)
You can integrate cryptocurrency APIs such as:

CoinGecko API (Free)

Binance API

CoinMarketCap API

Example API call using http:

dart
Copy code
final response = await http.get(
  Uri.parse('https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd'),
);


📄 License
This project is open-source and available under the MIT License.

yaml
Copy code
