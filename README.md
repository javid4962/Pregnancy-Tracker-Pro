# Pregnancy Tracker Pro

Pregnancy Tracker Pro is a comprehensive Flutter-based mobile application designed to guide expectant mothers through their pregnancy journey week by week. The app provides detailed insights into baby development, health tips, and nutritional advice in multiple languages, ensuring valuable information is accessible to a wide audience.

## Table of Contents
- [Features](#features)
- [Screenshots](#screenshots)
- [Installation](#installation)
- [Project Structure](#project-structure)
- [Dependencies](#dependencies)
- [App Overview](#app-overview)
- [Upcoming Features](#upcoming-features)
- [Author](#author)

## Features

- **Week-by-Week Tracking**: Detailed information on baby size (fruit/veg comparisons), development milestones, and health tips for weeks 1 through 40.
- **Multilingual Support**: Fully localized content in English, Hindi (हिंदी), Tamil (தமிழ்), Kannada (ಕನ್ನಡ), and Telugu (తెలుగు).
- **Text-to-Speech (TTS)**: Audio narration for weekly updates in all supported languages.
- **Health Tips**: A dedicated section for general pregnancy health advice (nutrition, exercise, mental well-being).
- **Wallpapers**: A gallery of beautiful wallpapers to celebrate the journey.
- **Image Previews**: High-quality visual aids for baby development stages.
- **Offline Capability**: Core content is bundled with the app for offline access.

## Screenshots

Explore the application interface:

<div style="display: flex; flex-wrap: wrap; gap: 10px;">
    <img src="screenshots/ss1.png" width="180" />
    <img src="screenshots/ss2.png" width="180" />
    <img src="screenshots/ss3.png" width="180" />
    <img src="screenshots/ss4.png" width="180" />
    <img src="screenshots/ss5.png" width="180" />
    <img src="screenshots/ss6.png" width="180" />
    <img src="screenshots/ss7.png" width="180" />
    <img src="screenshots/ss8.png" width="180" />
    <img src="screenshots/ss9.png" width="180" />
    <img src="screenshots/ss10.png" width="180" />
</div>

## Installation

Follow these steps to set up the project locally:

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/javid4962/Pregnancy-Tracker-Pro.git
    cd Pregnancy-Tracker-Pro
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the application**:
    ```bash
    flutter run
    ```

## Project Structure

A high-level overview of the `lib` directory:

```
lib/
├── main.dart                  # Application entry point and localization setup
├── home.dart                  # Main dashboard with Tab navigation
├── splash.dart                # Splash screen with localization initialization
├── intro.dart                 # Intro/Onboarding screen for language selection
├── baby_week_screen.dart      # Core feature: Weekly tracking view
├── tips_screen.dart           # Health tips section
├── wallpapers.dart            # Wallpapers gallery
├── preview.dart               # Image preview utility
└── supporting/
    ├── baby_week_data.dart    # Localized data for all 40 weeks
    ├── language_provider.dart # State management for language switching
    ├── language_selector.dart # UI widget for changing languages
    └── appbar_actions.dart    # Common app bar actions (Share, About, etc.)
```

## Dependencies

Key packages used in this project:

- **flutter_tts**: ^4.2.2 (Text-to-Speech functionality)
- **share_plus**: ^11.0.0 (Content sharing)
- **url_launcher**: ^6.3.1 (Opening external links)
- **provider**: ^6.1.5 (State management)
- **shared_preferences**: ^2.5.3 (Local data persistence)
- **cached_network_image**: ^3.4.1 (Efficient image loading)
- **flutter_svg**: ^2.2.0 (SVG asset rendering)
- **shimmer**: ^3.0.0 (Loading effects)
- **google_mobile_ads**: ^6.0.0 (AdMob integration)

## App Overview

**Pregnancy Tracker Pro** is built with a focus on user experience and accessibility. Upon launching, users are greeted with a splash screen that initializes their language preferences. New users are guided through an intro screen to select their preferred language.

The **Home Screen** serves as the central hub, offering easy navigation between:
1.  **Weekly Tracker**: The primary view where users can swipe through weeks to see their baby's growth alongside food recommendations and heartbeat info.
2.  **Tips**: Curated advice for a healthy pregnancy.
3.  **Wallpapers**: Aesthetic backgrounds for personalization.

The app uses `Provider` for state management, ensuring seamless language switching across all screens without reloading the app.

## Upcoming Features

- **Kick Counter**: A tool to track baby movements.
- **Contraction Timer**: A utility for timing contractions during labor.
- **Weight Tracker**: A graph to monitor maternal weight gain.
- **PDF Export**: Export weekly summaries for medical consultations.
- **Dark Mode**: System-wide dark theme support.

## Author


**Javid**
- GitHub: [@javid4962](https://github.com/javid4962)

---

