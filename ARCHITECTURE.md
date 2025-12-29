# TradeBrain - Trading Signals App

A professional Flutter application that displays real-time trading signals from a FastAPI backend using Clean Architecture and BLoC state management.

## 📱 Features

- **Real-time Trading Signals**: Fetches trading signals (BUY/SELL/HOLD) from local FastAPI backend
- **Premium UI**: Financial dark mode theme with professional styling
- **Action-based Differentiation**: 
  - BUY signals in green (Emerald)
  - SELL signals in red
  - HOLD signals in amber
- **Animated Cards**: Smooth slide-in animations with staggered timing
- **Pull-to-Refresh**: Easy refresh mechanism for latest signals
- **Expandable Details**: Tap cards to view reasoning and source links
- **Confidence Score**: Visual progress indicator for signal confidence
- **Error Handling**: Graceful error states with retry functionality

## 🏗️ Architecture

The app follows **Clean Architecture** with a Feature-First approach, separating concerns into:

### Layers

```
lib/
├── features/
│   └── signals/                    # Feature module
│       ├── data/                   # Data layer
│       │   ├── datasources/        # API communication
│       │   ├── models/             # JSON models
│       │   ├── mappers/            # Model ↔ Entity conversion
│       │   └── repositories/       # Repository implementations
│       ├── domain/                 # Business logic layer
│       │   ├── entities/           # Core business objects
│       │   ├── repositories/       # Abstract interfaces
│       │   └── usecases/           # Business logic
│       └── presentation/           # UI layer
│           ├── bloc/               # State management (BLoC)
│           ├── screens/            # Full-screen widgets
│           └── widgets/            # Reusable UI components
└── core/
    ├── di/                         # Dependency injection
    └── theme/                      # App theming
```

### State Management

**BLoC Pattern** with events and states:
- `FetchSignalsEvent` - Initial fetch of signals
- `RefreshSignalsEvent` - Pull-to-refresh action
- `SignalsLoading` - Loading state
- `SignalsLoaded` - Successfully loaded signals
- `SignalsError` - Error with message

## 🔌 Backend Integration

### API Endpoint
```
GET http://10.0.2.2:8000/api/v1/signals
```

*Note: Uses `10.0.2.2` for Android Emulator and `localhost` for iOS*

### Expected Response Format
```json
{
  "status": "success",
  "data": [
    {
      "ticker": "TATASTEEL",
      "action": "BUY",
      "confidence": 85,
      "entry_price": 105.5,
      "target_price": 112.0,
      "stop_loss": 102.0,
      "reasoning": "Brief technical analysis summary...",
      "source_url": "https://example.com/analysis",
      "created_at": "2023-10-27T10:00:00"
    }
  ]
}
```

## 🎨 Theme

### Dark Mode Colors
- **Background**: `#0F1419`
- **Card Surface**: `#252B3A`
- **Primary Accent**: `#3B82F6` (Blue)
- **BUY Color**: `#10B981` (Green)
- **SELL Color**: `#EF4444` (Red)
- **HOLD Color**: `#F59E0B` (Amber)
- **Text Primary**: `#FFFFFF`
- **Text Secondary**: `#9CA3AF` (Gray)

### Typography
Professional typography using **Google Fonts (Inter)**:
- Display fonts for large headlines
- Inter for body text
- Proper font weights (w400, w500, w600, w700)

## 📦 Dependencies

- **flutter_bloc** (8.1.3) - State management
- **dio** (5.4.0) - HTTP client
- **equatable** (2.0.5) - Value equality
- **intl** (0.19.0) - Date/time formatting
- **url_launcher** (6.2.1) - Open external URLs
- **google_fonts** (6.1.0) - Professional typography
- **flutter_animate** (4.5.0) - Card animations

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.8.1+)
- Dart SDK
- Running FastAPI backend on `http://localhost:8000`

### Setup Instructions

1. **Clone and Navigate**
   ```bash
   cd TradeBrain
   ```

2. **Get Dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the App**
   ```bash
   # Android Emulator
   flutter run
   
   # iOS Simulator
   flutter run -d <device-id>
   ```

### Backend Setup

Ensure your FastAPI backend is running on `http://localhost:8000` with the signals endpoint:

```python
from fastapi import FastAPI
from datetime import datetime

app = FastAPI()

@app.get("/api/v1/signals")
async def get_signals():
    return {
        "status": "success",
        "data": [
            {
                "ticker": "TATASTEEL",
                "action": "BUY",
                "confidence": 85,
                "entry_price": 105.5,
                "target_price": 112.0,
                "stop_loss": 102.0,
                "reasoning": "Strong bullish momentum with support at 102",
                "source_url": "https://example.com/analysis",
                "created_at": datetime.now().isoformat()
            }
        ]
    }
```

## 📋 Git Workflow

Commits follow semantic versioning:
- `setup:` - Project initialization and structure
- `feat:` - New features
- `ui:` - UI/UX improvements
- `fix:` - Bug fixes

View commit history:
```bash
git log --oneline
```

## 🔄 Data Flow

```
SignalsFeedScreen (UI)
        ↓
   SignalsBloc (State Management)
        ↓
  FetchSignalsUseCase (Business Logic)
        ↓
  SignalsRepository (Interface)
        ↓
  SignalsRepositoryImpl (Implementation)
        ↓
  SignalsRemoteDataSource (API)
        ↓
  Dio HTTP Client
        ↓
  FastAPI Backend
```

## 🎯 Key Features Implementation

### 1. Pull-to-Refresh
Implemented using Flutter's `RefreshIndicator` with `RefreshSignalsEvent`:
```dart
RefreshIndicator(
  onRefresh: () async {
    context.read<SignalsBloc>().add(const RefreshSignalsEvent());
  },
  child: ListView.builder(...)
)
```

### 2. Card Animations
Staggered slide-in animations using `flutter_animate`:
```dart
.animate()
.slideX(
  begin: -1, end: 0,
  duration: Duration(milliseconds: 500 + (index * 100))
)
.fadeIn(duration: Duration(...))
```

### 3. Error Handling
Comprehensive error states with retry buttons and clear messaging.

### 4. Responsive Design
Cards and layouts adapt to different screen sizes with proper spacing and constraints.

## 🛠️ Development

### Project Structure
- Clean separation of concerns
- Testable business logic
- Reusable components
- Dependency injection for easy testing

### Adding New Features
1. Create feature folder under `lib/features/`
2. Implement data, domain, and presentation layers
3. Create corresponding BLoC for state management
4. Update ServiceLocator for dependency injection
5. Follow semantic git commits

## 📝 Notes

- The app gracefully handles network errors and displays appropriate error messages
- All prices are formatted to 2 decimal places
- Timestamps are formatted as `MMM dd, yyyy • hh:mm a`
- The API base URL is configurable (see `signals_remote_datasource.dart`)
- All code follows Dart linting rules (see `analysis_options.yaml`)

## 🎓 Architecture Benefits

✅ **Testability** - Each layer can be tested independently  
✅ **Maintainability** - Clear separation of concerns  
✅ **Scalability** - Easy to add new features  
✅ **Reusability** - Components can be reused across the app  
✅ **Flexibility** - Easy to swap implementations (e.g., different API clients)

## 📄 License

Project for TradeBrain - Trading Signals Platform

---

**Happy Trading! 📈**
