# Flutter Radial Hero Animation Demo - Bookshop

This Flutter demo application showcases **Radial Hero Animation** in a bookshop context. When users tap on a book card, it creates a beautiful circular reveal animation that transitions to the book detail page.

## 🎯 Demo Features

### Radial Hero Animation
- **Circular Reveal Effect**: When tapping a book card, the detail page is revealed through a circular expansion animation
- **Dynamic Center Point**: The animation originates from the exact position of the tapped book card
- **Smooth Transitions**: 600ms forward animation with 400ms reverse animation
- **Custom Clipper**: Uses `CircularRevealClipper` for precise circular masking

### Bookshop Interface
- **Grid Layout**: Beautiful 2x2 grid of book cards with modern design
- **Book Cards**: Each card displays cover image, title, author, genre, rating, price, and page count
- **Hero Animation**: Book covers seamlessly transition between list and detail views
- **Responsive Design**: Adapts to different screen sizes

### Book Detail Page
- **Expanded App Bar**: Large book cover with gradient overlay
- **Comprehensive Information**: Title, author, description, price, pages, publication date
- **Interactive Elements**: Add to cart, preview, and favorite buttons
- **Smooth Animations**: Fade and slide animations for content reveal

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation
1. Clone the repository
2. Navigate to the project directory
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to start the app

### Demo Credentials
- **Username**: `testuser`
- **Password**: `password123`

## 🎨 Animation Implementation

### Radial Hero Animation Components

#### 1. RadialHeroAnimation Widget
```dart
class RadialHeroAnimation extends StatelessWidget {
  final Animation<double> animation;
  final Widget child;
  final Offset? center;
  
  // Creates circular reveal effect using CustomClipper
}
```

#### 2. CircularRevealClipper
```dart
class CircularRevealClipper extends CustomClipper<Path> {
  final Offset center;
  final double radius;
  
  // Creates circular path for clipping
}
```

#### 3. RadialPageRoute
```dart
class RadialPageRoute<T> extends PageRouteBuilder<T> {
  // Custom page route with radial transition
}
```

### Key Animation Features

1. **Dynamic Center Calculation**: 
   - Captures the exact position of the tapped book card
   - Uses `RenderBox.localToGlobal()` for precise positioning

2. **Circular Masking**:
   - Uses `ClipPath` with `CircularRevealClipper`
   - Creates smooth circular expansion effect

3. **Hero Animation Integration**:
   - Book covers use Hero widgets for seamless transitions
   - Maintains visual continuity between pages

## 📱 User Experience

### Navigation Flow
1. **Login Page**: Beautiful welcome screen with demo credentials
2. **Bookshop Grid**: Browse available books in an attractive grid layout
3. **Book Detail**: Tap any book to see the radial hero animation in action
4. **Interactive Features**: Add to cart, preview, and favorite functionality

### Visual Design
- **Color Scheme**: Deep purple primary with clean white backgrounds
- **Typography**: Modern, readable fonts with proper hierarchy
- **Shadows & Elevation**: Subtle shadows for depth and modern feel
- **Responsive Layout**: Adapts to different screen sizes

## 🛠 Technical Implementation

### File Structure
```
lib/
├── models/
│   └── book.dart                 # Book data model and sample data
├── Pages/
│   ├── LoginPage.dart           # Welcome/login screen
│   ├── BookshopPage.dart        # Main book grid with radial animation
│   └── BookDetailPage.dart      # Detailed book view
├── utils/
│   └── RadialHeroAnimation.dart # Radial animation implementation
└── main.dart                    # App entry point
```

### Dependencies
- `flutter/material.dart` - Core Flutter widgets
- No external dependencies required for animations

## 🎬 Animation Showcase

The radial hero animation demonstrates:
- **Smooth Circular Reveal**: From book card to full detail page
- **Precise Positioning**: Animation originates from exact tap location
- **Visual Continuity**: Hero animation maintains book cover consistency
- **Performance**: Efficient custom clipper implementation

## 🔧 Customization

### Animation Timing
```dart
transitionDuration: const Duration(milliseconds: 600),
reverseTransitionDuration: const Duration(milliseconds: 400),
```

### Animation Curve
```dart
curve: Curves.easeOut, // Can be customized
```

### Circle Size
```dart
final maxRadius = screenSize.width * 1.5; // Adjustable multiplier
```

## 📚 Educational Value

This demo is perfect for learning:
- Custom page transitions in Flutter
- Hero animations and shared element transitions
- Custom clippers and path animations
- Complex UI layouts and responsive design
- State management and navigation patterns

## 🎯 Use Cases

The radial hero animation pattern is ideal for:
- E-commerce product browsing
- Photo galleries and media viewers
- Card-based interfaces
- Any app requiring smooth, engaging transitions
- Showcasing Flutter's animation capabilities

---

**Note**: This is a demonstration app showcasing Flutter's radial hero animation capabilities. The book data and images are for demo purposes only.
