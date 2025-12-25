# 🚗 SmartDrive: Your AI Driving Co-Pilot

SmartDrive is a state-of-the-art Flutter mobile application designed to enhance driver safety and provide a seamless navigation experience. By leveraging advanced machine learning and AI, SmartDrive monitors driver fatigue, provides smart routing, and offers a hands-free voice assistant to ensure every journey is safe and comfortable.

---

## ✨ Key Features

### 👁️ Real-Time Drowsiness Detection
Powered by **Google ML Kit**, SmartDrive uses the front-facing camera to monitor eye-closure patterns. 
- **Intelligent Alerts**: Triggers an audible alarm if eyes are closed for more than 5 seconds.
- **Emergency Escalation**: Automatically sends an **SMS alert** with your precise GPS location to emergency contacts if drowsiness persists for 12 seconds.

### 🗺️ Smart Navigation & Safety
- **Live Maps**: Integrated OpenStreetMap for real-time navigation.
- **POI Discovery**: One-tap access to nearby critical services like **hospitals**.
- **Speed Monitoring**: Dynamic speed limit detection and display.
- **Rerouting**: Intelligent route adjustments to keep you on the fastest path.

### 🎙️ AI Voice Assistant (Hands-Free)
Interact with your co-pilot without taking your hands off the wheel.
- **Groq AI Integration**: Powered by high-speed inference from **Groq** using the **Llama 3.3** model.
- **Speech-to-Text & TTS**: Fully hands-free interaction for a distraction-free experience.

### 📱 Premium Glassmorphic UI 
- **Modern Design**: A sleek, dark-themed interface using glassmorphism for a premium feel.
- **Minimal Distraction**: Designed with high-contrast elements and ergonomic layouts for safe in-car use.

---

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **AI/ML**: [Google ML Kit](https://developers.google.com/ml-kit) (Face Detection), [Groq Cloud](https://groq.com/) (Llama 3.3)
- **Maps**: [Flutter Map](https://pub.dev/packages/flutter_map) (OpenStreetMap)
- **Services**: [Geolocator](https://pub.dev/packages/geolocator), [Audioplayers](https://pub.dev/packages/audioplayers), [Speech to Text](https://pub.dev/packages/speech_to_text), [Flutter TTS](https://pub.dev/packages/flutter_tts)

---

## 🚀 Getting Started

1.  **Clone the Repository**:
    ```bash
    git clone https://github.com/your-username/smart_drive.git
    cd smart_drive
    ```
2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Setup Secrets**:
    - Create a `lib/secrets.dart` file.
    - Add your Groq API key:
      ```dart
      const String GROQ_API_KEY = "YOUR_API_KEY_HERE";
      ```
4.  **Run the App**:
    ```bash
    flutter run
    ```

---

## 🛡️ Safety Note
*SmartDrive is designed as an assistive tool. It is not a substitute for attentive driving. Always pull over and rest if you feel fatigued.*

---
*Created with ❤️ for a safer road.*
