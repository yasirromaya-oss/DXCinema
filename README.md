# DXCinema - iOS Movie & Series Streaming App

<div align="center">

![iOS](https://img.shields.io/badge/iOS-13.0+-blue.svg)
![Swift](https://img.shields.io/badge/Swift-5.0-orange.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)
![Platform](https://img.shields.io/badge/Platform-iOS-lightgrey.svg)

A modern, feature-rich iOS application for browsing and streaming movies and TV series, built with clean architecture principles and native iOS technologies.

[Features](#-features) • [Architecture](#-architecture) • [Tech Stack](#-tech-stack) • [Installation](#-installation) • [Project Structure](#-project-structure) • [Screenshots](#-screenshots)

</div>

---

## 📱 Features

### Core Functionality
- **Movie & Series Browsing**: Browse through extensive collections of movies and TV series
- **Advanced Filtering**: Filter content by genre, country, actors, directors, writers, and production companies
- **Search Functionality**: Real-time search with suggestions
- **Favorites Management**: Save and manage favorite content
- **Watch History**: Track viewing history
- **Video Player**: Custom-built video player with quality selection, subtitles, and playback controls
- **Download Manager**: Download content for offline viewing
- **Categories & Genres**: Explore content by categories and genres
- **Notifications**: Stay updated with new content notifications
- **Feedback System**: Rate content and submit feedback

### User Experience
- **Dark Theme**: Beautiful dark UI optimized for media consumption
- **Smooth Animations**: Native iOS animations and transitions
- **Responsive Design**: Supports all iPhone screen sizes
- **Localization**: Multi-language support (English/Arabic)
- **Pull-to-Refresh**: Intuitive data refresh mechanism
- **Infinite Scroll**: Paginated content loading

---

## 🏗️ Architecture

### VIPER Pattern
The application follows the **VIPER (View, Interactor, Presenter, Entity, Router)** architecture pattern, ensuring:

- **Separation of Concerns**: Each module has clear responsibilities
- **Testability**: Business logic is isolated and easily testable
- **Maintainability**: Clean, modular code structure
- **Scalability**: Easy to add new features and modules

```
┌─────────────┐
│    View     │ ← User Interface
└──────┬──────┘
       │
┌──────▼──────┐
│  Presenter  │ ← Presentation Logic
└──────┬──────┘
       │
┌──────▼──────┐
│  Interactor │ ← Business Logic
└──────┬──────┘
       │
┌──────▼──────┐
│   Entity    │ ← Data Models
└─────────────┘
       │
┌──────▼──────┐
│   Router    │ ← Navigation
└─────────────┘
```

### Key Architectural Decisions

1. **Protocol-Oriented Programming**: Extensive use of protocols for dependency injection and testability
2. **Dependency Injection**: Clean dependency management through initializers
3. **Repository Pattern**: Abstraction layer for data access (Remote/Local)
4. **Service Layer**: Centralized services for network, database, and business logic
5. **Mock Data Service**: Complete demo data implementation for showcase purposes

---

## 🛠️ Tech Stack

### Core Technologies
- **Swift 5.0+**: Modern Swift with latest language features
- **iOS 13.0+**: Support for modern iOS features
- **UIKit**: Native iOS UI framework
- **Foundation**: Core iOS frameworks

### Dependencies (Swift Package Manager)
- **Kingfisher** (v7.0+): Asynchronous image downloading and caching
- **SnapKit** (v5.0+): Elegant Auto Layout DSL
- **RealmSwift** (v10.0+): Mobile database for local data persistence

### Custom Implementations
- **SimpleMarqueeLabel**: Custom scrolling label component
- **SimpleStarRatingView**: Native star rating UI component
- **MockDataService**: Comprehensive demo data service
- **Custom Video Player**: Full-featured media player with controls

### Frameworks & APIs
- **AVFoundation**: Video playback and media handling
- **CoreData**: Data persistence (legacy support)
- **URLSession**: Network layer implementation
- **UserNotifications**: Push notification support

---

## 📦 Installation

### Prerequisites
- Xcode 12.0 or later
- iOS 13.0+ deployment target
- Swift 5.0+
- macOS 10.15+ (for development)

### Setup Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/yasirromaya-oss/DXCinema.git
   cd DXCinema
   ```

2. **Open the project**
   ```bash
   open DXCinema.xcodeproj
   ```

3. **Resolve Swift Package Dependencies**
   - Xcode will automatically resolve packages on first build
   - Or manually: `File` → `Packages` → `Resolve Package Versions`

4. **Build and Run**
   - Select your target device or simulator
   - Press `Cmd + R` to build and run

### Configuration
- The app uses demo/mock data by default (no backend required)
- All network requests are handled by `MockDataService`
- No API keys or configuration files needed

---

## 📁 Project Structure

```
DXCinema/
├── App/
│   ├── Core/                    # App lifecycle & dependencies
│   │   ├── AppDelegate.swift
│   │   ├── SceneDelegate.swift
│   │   └── AppDependencies.swift
│   ├── Helpers/                 # Reusable UI components
│   │   ├── SimpleMarqueeLabel.swift
│   │   ├── SimpleStarRatingView.swift
│   │   └── ImageViewWithGradient.swift
│   ├── Resources/                # Assets, strings, constants
│   └── Configuration/           # Info.plist, entitlements
│
├── Scenes/                       # Feature modules (VIPER)
│   ├── Home/                     # Home screen with collections
│   ├── Movies/                   # Movies listing
│   ├── Series/                   # TV series listing
│   ├── MovieDetails/            # Movie detail view
│   ├── SeriesDetails/           # Series detail view
│   ├── Search/                  # Search functionality
│   ├── Filter/                  # Advanced filtering
│   ├── Categories/              # Category browsing
│   ├── Favoirte/                # Favorites management
│   ├── History/                 # Viewing history
│   ├── Download/                # Download manager
│   ├── Feedback/                # User feedback
│   └── Notification/            # Notifications
│
├── Services/                     # Business logic services
│   ├── NetworkManager/          # Network layer & API calls
│   ├── MockDataService/         # Demo data service
│   ├── DatabaseManager/         # Local database (Realm)
│   ├── DownloadManager/         # File download management
│   └── PlayerManager/          # Video player service
│
└── Repository/                  # Data layer
    ├── Remote/                  # API models & routers
    └── Local/                   # Local data models
```

---

## 🎨 Key Features Implementation

### 1. Network Layer
- **Custom URLSession-based networking**: No third-party dependencies
- **Protocol-oriented design**: `URLRequestConvertible` for routing
- **Mock data integration**: Seamless fallback to demo data
- **Error handling**: Comprehensive error management

### 2. Data Persistence
- **RealmSwift**: Fast, efficient local database
- **CoreData**: Legacy support for existing data
- **Offline-first approach**: Content available without network

### 3. Video Player
- **Custom AVPlayer implementation**: Full control over playback
- **Quality selection**: Multiple video quality options
- **Subtitle support**: Built-in subtitle handling
- **Background playback**: Continue playing in background
- **Download support**: Offline video playback

### 4. UI Components
- **Custom collection views**: Optimized for media content
- **Marquee labels**: Auto-scrolling text for long titles
- **Star ratings**: Interactive rating components
- **Gradient overlays**: Beautiful image overlays
- **Pull-to-refresh**: Native refresh controls

### 5. Filter System
- **Multi-criteria filtering**: Genre, country, actors, directors, writers, productions
- **Sort options**: Sort by rating, views, date, year
- **Real-time updates**: Instant filter application

---

## 🔧 Technical Highlights

### Code Quality
- ✅ **Protocol-Oriented Programming**: Extensive protocol usage
- ✅ **Dependency Injection**: Clean architecture principles
- ✅ **Separation of Concerns**: Clear module boundaries
- ✅ **Error Handling**: Comprehensive error management
- ✅ **Memory Management**: Proper use of weak references
- ✅ **Type Safety**: Strong typing throughout

### Performance Optimizations
- **Image Caching**: Kingfisher for efficient image loading
- **Lazy Loading**: Paginated content loading
- **Cell Reuse**: Optimized collection/table view cells
- **Background Processing**: Async operations for smooth UI

### Best Practices
- **MVVM/VIPER Hybrid**: Clean architecture patterns
- **Reactive Updates**: Observer patterns for data changes
- **Localization Ready**: Multi-language support structure
- **Accessibility**: iOS accessibility features

---

## 📸 Screenshots

*Add screenshots of your app here*

---

## 🚀 Future Enhancements

- [ ] User authentication and profiles
- [ ] Social features (sharing, reviews)
- [ ] Advanced recommendations engine
- [ ] Chromecast/AirPlay support
- [ ] Watch party features
- [ ] Enhanced analytics

---

## 🧪 Testing & Demo Data

The app includes comprehensive mock data for demonstration purposes:
- All network requests are handled by `MockDataService`
- No backend connection required
- Fully functional demo with realistic data
- Perfect for showcasing and portfolio purposes
- Complete filter system with demo data for all categories

---

## 📊 Project Statistics

- **Total Scenes**: 15+ feature modules
- **Architecture Pattern**: VIPER (View, Interactor, Presenter, Entity, Router)
- **Dependencies**: 3 (Kingfisher, SnapKit, RealmSwift via SPM)
- **Custom Components**: 3+ reusable UI components
- **Localization**: 2 languages (English/Arabic)
- **iOS Version**: 13.0+
- **Swift Version**: 5.0+

---

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

---

## 👤 Author

**Yasir N. Ramaya**

- GitHub: [@yasirromaya-oss](https://github.com/yasirromaya-oss)
- Repository: [DXCinema](https://github.com/yasirromaya-oss/DXCinema)

---

## 🙏 Acknowledgments

- Built as a showcase project demonstrating iOS development skills
- Uses demo data for demonstration purposes
- Inspired by modern streaming platforms
- Migrated from CocoaPods to Swift Package Manager for modern dependency management

---

<div align="center">

**Built with ❤️ using Swift and UIKit**

⭐ Star this repo if you find it helpful!

</div>
