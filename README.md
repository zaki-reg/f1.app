
# 🏎️ F1 Driver Stats App

A modern Flutter application that brings Formula 1 driver information to your fingertips. Built with clean architecture, Cubit state management, and powered by the OpenF1 API [attached_file:1].

## 📱 Demo & Gallery

<p align="center">
  <img src="https://github.com/user-attachments/assets/07ab4008-bf7a-40f1-a494-80ce207a7f1e" width="22%" alt="App Demo GIF" />
  <img src="https://github.com/user-attachments/assets/2a1404f6-7a56-4f1e-a6cc-1d19c07f93c6" width="22%" alt="Home Screen" />
  <img src="https://github.com/user-attachments/assets/edaa5b65-e39d-40d3-a460-57020f1ff5c7" width="22%" alt="Driver Details Top" />
  <img src="https://github.com/user-attachments/assets/d333faa0-eeb5-488f-9719-7be0addd511d" width="22%" alt="Driver Details Stats" />
</p>

## ✨ Features

- **Live Driver Grid**: Fetches the current F1 season driver lineup using `session_key=latest`
- **Dynamic Team Colors**: Each card and detail screen uses official team colors from the API
- **High-Resolution Images**: Automatically strips image transformation parameters to load full-quality driver photos
- **Smooth Animations**: Hero transitions between list and detail views
- **Robust Error Handling**: Graceful fallbacks for missing assets (country flags, team logos, headshots)
- **Responsive Design**: Adapts text sizing to prevent overflow on different screen sizes
- **Clean UI**: Modern card-based interface with gradient overlays and team branding

## 🛠️ Tech Stack

- **Flutter**: Cross-platform mobile framework
- **Cubit (flutter_bloc)**: State management solution
- **Dio**: HTTP client for API requests
- **flutter_svg**: SVG rendering for country flags
- **OpenF1 API**: Real-time and historical Formula 1 data

## 🏗️ Architecture

The app follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── constants/          # App-wide constants (colors, strings, API URLs)
├── data/              
│   ├── models/        # Data models (Driver)
│   ├── repositories/  # Data layer abstraction
│   └── services/      # API communication (Dio)
├── logic/
│   └── cubit/         # Business logic & state management
└── presentation/
    ├── screens/       # UI pages (Home, Driver Details)
    └── widgets/       # Reusable UI components
```

### Data Flow

```
API (OpenF1) → Service → Repository → Cubit → UI
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0+
- Dart 3.0+
- An IDE (VS Code, Android Studio, etc.)

### Installation

1. **Clone the repository**
   ```
   git clone https://github.com/yourusername/f1-app.git
   cd f1-app
   ```

2. **Install dependencies**
   ```
   flutter pub get
   ```

3. **Add Assets**
   
   Ensure you have the following assets in the correct directories:
   - `assets/fonts/FugazOne-Regular.ttf`
   - `assets/vectors/countries/*.svg` (country flags)
   - `assets/images/logos/*.png` (team logos)

4. **Run the app**
   ```
   flutter run
   ```

## 🔧 Configuration

### API Endpoint

The app uses OpenF1's public API. No authentication required for historical data.

```
// lib/constants/strings.dart
const String baseUrl = 'https://api.openf1.org/v1';
const String getDriversUrl = '/drivers?session_key=latest';
```

### Team Logo Mapping

Update `lib/presentation/widgets/driver_card_test.dart` if team names change:

```
final Map<String, String> teamMap = {
  'Kick Sauber': 'Alfa Romeo',
  'Racing Bulls': 'AlphaTauri',
  // Add new mappings here
};
```

## 📡 OpenF1 API Integration

The app leverages the following OpenF1 endpoints:

- **Drivers**: `/v1/drivers?session_key=latest`
  - Returns current season driver data including name, team, headshot, country code, and team color

### Example Response
```
{
  "driver_number": 1,
  "full_name": "Max VERSTAPPEN",
  "name_acronym": "VER",
  "team_name": "Red Bull Racing",
  "team_colour": "3671C6",
  "headshot_url": "https://formula1.com/.../maxver01.png",
  "country_code": "NED"
}
```

## 🎨 Customization

### Theme Colors

Edit `lib/constants/app_colors.dart` to customize the color scheme.

### Fonts

The app uses the **Fugaz One** font family. To change it, update `pubspec.yaml` and the `TextStyle` widgets.

## 🐛 Known Issues & Solutions

1. **Missing Team Logos**: Some 2024/2025 team names differ from asset filenames. The app includes a mapping function to handle this.
2. **Empty Country Codes**: Occasionally the API returns empty country codes. The app checks for this before rendering SVGs.
3. **Text Overflow**: Long driver names use `FittedBox` to automatically scale down text.

## 📝 Future Enhancements

- [ ] Fetch real driver statistics (points, podiums, championships) from additional API endpoints
- [ ] Add race calendar and live timing
- [ ] Implement dark/light theme toggle
- [ ] Add driver comparison feature
- [ ] Cache data for offline access
- [ ] Add unit and widget tests

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **OpenF1 API** for providing free, real-time Formula 1 data
- **Formula1.com** for driver images and branding assets
- **Flutter Community** for excellent packages and support

## 📧 Contact

Project Link: [https://github.com/yourusername/f1-app](https://github.com/zaki-reg/f1.app)

---

**Note**: This app is not affiliated with or endorsed by Formula 1, FIA, or any F1 teams. All trademarks and copyrights belong to their respective owners.
