# 🌤️ SkyCast

A modern weather application built with **Flutter** that provides real-time weather information using the **OpenWeather API**.

SkyCast allows users to search weather by city or use their current location to instantly view live weather conditions.

---

## 📱 Screenshots

> Add screenshots here after uploading them to GitHub.

| Home | Weather |
|------|---------|
| ![Home](screenshots/home.png) | ![Weather](screenshots/weather.png) |

---

## ✨ Features

- 🔍 Search weather by city
- 📍 Get weather using current location
- 🌡️ Real-time temperature
- ☁️ Weather condition
- 💧 Humidity
- 🌬️ Wind speed
- 🌡️ Feels like temperature
- 🎨 Dynamic background based on weather
- ✨ Smooth weather card animation
- 🔐 API key stored securely using `.env`
- 📱 Android release build support

---

## 🛠 Built With

- Flutter
- Dart
- OpenWeather API
- HTTP Package
- Flutter Dotenv
- Geolocator

---

## 📂 Project Structure

```
lib/
│
├── models/
│   └── weather.dart
│
├── screens/
│   └── home_screen.dart
│
├── services/
│   └── weather_service.dart
│
├── utils/
│   └── weather_background.dart
│
├── widgets/
│   ├── custom_app_bar.dart
│   ├── search_bar_widget.dart
│   ├── weather_card.dart
│   └── weather_info_tile.dart
│
└── main.dart
```

---

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/yourusername/skycast.git
```

```bash
cd skycast
```

---

### 2. Install dependencies

```bash
flutter pub get
```

---

### 3. Create a `.env` file

Create a file named:

```
.env
```

Add your OpenWeather API key:

```env
OPENWEATHER_API_KEY=YOUR_API_KEY_HERE
```

---

### 4. Run the application

```bash
flutter run
```

---

## 📦 Build Release APK

```bash
flutter build apk --release
```

Or build smaller APKs:

```bash
flutter build apk --release --split-per-abi
```

---

## 🔑 Getting an API Key

1. Create a free account at:

https://openweathermap.org/api

2. Generate an API key.

3. Add it to your `.env` file.

---

## 📚 What I Learned

This project helped me learn:

- Flutter fundamentals
- Stateful and Stateless Widgets
- Project architecture
- REST API integration
- JSON parsing
- Environment variables
- HTTP networking
- Reusable widgets
- Android permissions
- Building release APKs
- Debugging Flutter applications

---

## 🚧 Future Improvements

- 🌙 Dark Mode
- 📅 5-Day Forecast
- ⏰ Hourly Forecast
- ⭐ Favorite Cities
- 📊 Air Quality Index
- 🌅 Sunrise & Sunset
- 🌍 Multi-language Support
- 🎨 Better animations

---

## 📄 License

This project is licensed under the MIT License.

---

## 👨‍💻 Author

**Raj Kumar**

Built as a Flutter learning project while exploring mobile app development.

If you found this project helpful, feel free to ⭐ the repository!