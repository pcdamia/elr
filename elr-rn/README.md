# ELR Podcast App - React Native

**Repository:** [https://github.com/pcdamia/elr](https://github.com/pcdamia/elr)

Cross-platform React Native app for the ELR Morning Show podcast. Built with React Native, TypeScript, and React Navigation.

## Features

- ✅ Video player for live streams and past episodes
- ✅ Tabbed interface (Comments, News, Guru, Events)
- ✅ Home view with navigation cards (Live, Past Shows, Segments, Events, Merchandise)
- ✅ News, Photos, and Wall views
- ✅ Music-influenced design theme (Gold & Blue)
- ✅ Cross-platform support (iOS & Android)

## Getting Started

### Prerequisites

- Node.js >= 18
- React Native CLI: `npm install -g react-native-cli`
- iOS: Xcode 14+ and CocoaPods
- Android: Android Studio and Android SDK (API 33+)

### Installation

```bash
# Navigate to project directory
cd elr-rn

# Install dependencies
npm install

# iOS setup
cd ios && pod install && cd ..

# Start Metro bundler
npm start

# Run on iOS (in a new terminal)
npm run ios

# Run on Android (in a new terminal)
npm run android
```

## Project Structure

```
elr-rn/
├── src/
│   ├── components/          # Reusable components
│   │   ├── VideoPlayer.tsx  # Video player component
│   │   └── TabbedContent.tsx # Tabbed interface
│   ├── screens/             # Screen components
│   │   ├── HomeScreen.tsx
│   │   ├── LiveScreen.tsx
│   │   ├── PastShowsScreen.tsx
│   │   ├── SegmentsScreen.tsx
│   │   └── MoreScreen.tsx
│   ├── navigation/          # Navigation setup
│   │   └── AppNavigator.tsx
│   └── styles/              # Theme and styles
│       └── theme.ts
├── App.tsx                  # Main app component
├── index.js                 # Entry point
└── package.json
```

## Key Dependencies

- `react-native-video` - Video playback
- `@react-navigation/native` - Navigation
- `react-native-linear-gradient` - Gradient backgrounds
- `react-native-vector-icons` - Icons
- `react-native-safe-area-context` - Safe area handling

## Design Theme

The app uses a music-influenced design with:
- **Primary Colors**: Gold (#FFD700) and Electric Blue (#00BFFF)
- **Background**: Black with gradient overlays
- **Typography**: Bold headlines with readable body text
- **Layout**: Card-based navigation with smooth transitions

## Project Planning

📋 **See [PROJECT_PLAN.md](./PROJECT_PLAN.md) for the complete development plan**

The project is organized into 10 phases:
1. Foundation & Core UI
2. Home View
3. Live Watch View
4. Segments View
5. Events View
6. Settings View
7. Backend Integration
8. Authentication
9. Offline Support
10. Polish & Optimization

🚀 **Quick Start**: See [QUICK_START.md](./QUICK_START.md) for immediate setup instructions.

## Next Steps

1. Review PROJECT_PLAN.md for detailed requirements
2. Start with Phase 1: Foundation & Core UI
3. Follow the git workflow outlined in PROJECT_PLAN.md
4. Complete each phase before moving to the next

## Development Notes

- All components are written in TypeScript
- Uses React Navigation for routing
- Video player supports both live and recorded content
- Tabbed content includes Comments, News, Guru, and Events sections
- Home screen features navigation cards to all major sections

## Building for Production

```bash
# iOS
cd ios
xcodebuild -workspace ELRApp.xcworkspace -scheme ELRApp -configuration Release

# Android
cd android
./gradlew assembleRelease
```

