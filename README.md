# FitFare - Fitness Aggregator Home Screen

FitFare ek modern Fitness Aggregator Application hai jahan users apne wellness points track kar sakte hain, nearby featured gyms discover kar sakte hain, upcoming sessions book kar sakte hain, aur top-rated trainers se connect kar sakte hain. 

Yeh project **Flutter**, **BLoC State Management**, aur **Clean Architecture Blueprint** ka use karke banaya gaya hai.

---

## 🚀 Key Features

* **Live Exact Location Geocoding:** Device ka real-time GPS coordinates (Latitude/Longitude) fetch karke use human-readable format (`Area, City`) mein reverse-geocode karta hai.
* **Strongly-Typed Model Architecture:** Pure application mein `dynamic` data types ko completely remove kiya gaya hai taaki application runtime crashes se safe rahe.
* **Dynamic State Management (BLoC):** Explicitly handle karta hai saari core system states ko:
  * `HomeLoadingState` (Shimmer/Loader layout)
  * `HomeLoadedState` (Data populated main UI list structure)
  * `HomeEmptyState` (Fallback message screen)
  * `HomeErrorState` (System error fallback with an active Retry trigger)
* **Smooth Horizontal Lists:** Dynamic mock-data arrays ka use karke large lists banayi gayi hain jo smooth horizontal scrolling feedback provide karti hain.
* **Pull-to-Refresh:** Screen ko pull karne par fresh device location aur architecture model data reload hota hai.

---

## 📂 Project Directory Structure

Project ko cleanly structural folders mein distribute kiya gaya hai:

```text
lib/
│
├── bloc/
│   └── home_controller.dart      # Events, States, aur Business Logic Handler (BLoC)
│
├── data/
│   ├── models/
│   │   └── home_models.dart      # Type-safe Models (Gym, Session, Trainer, HomeData)
│   └── services/
│       └── location_service.dart # Geolocator & Reverse Geocoding Wrapper Class
│
├── presentation/
│   └── home_screen.dart          # Base UI composite layout structure with BlocProvider
│
├── widget/                        # Highly Modular & Componentized Reusable Widgets
│   ├── featured_gyms.dart
│   ├── header_section.dart
│   ├── points_card.dart
│   ├── promoBanner.dart
│   ├── quick_access_grid.dart
│   ├── search_section.dart
│   ├── trainers_list.dart
│   └── upcoming_session.dart
│
└── main.dart                     # App configurations entrance root