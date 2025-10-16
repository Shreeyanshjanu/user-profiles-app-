# User Profiles App

A Flutter application built with Clean Architecture and MVVM pattern that displays random user profiles with filtering capabilities.

## 📱 Features

- **Clean Architecture** - Separated into Data, Domain, and Presentation layers
- **MVVM Pattern** - Using Riverpod for state management
- **Two Screens** - Home screen with grid layout and detailed profile screen
- **Like/Unlike** - Persistent favorites with SharedPreferences
- **Country Filter** - Filter users by country
- **Hero Animations** - Smooth image transitions between screens
- **Pull to Refresh** - Swipe down to reload users
- **Dark Theme** - Modern dark UI design
- **Error Handling** - Proper loading and error states
- **Image Caching** - Efficient image loading with caching

## 🛠️ Tech Stack

- **Flutter** - UI framework
- **Riverpod** - State management
- **HTTP** - API calls
- **Cached Network Image** - Image caching
- **SharedPreferences** - Local storage for favorites

## 🏗️ Architecture

lib/
├── data/
│ ├── models/ # Data models
│ ├── datasources/ # API and local data sources
│ └── repositories/ # Repository implementations
├── domain/
│ └── repositories/ # Repository interfaces
└── presentation/
├── providers/ # Riverpod providers
├── screens/ # UI screens
└── widgets/ # Reusable widgets