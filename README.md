# Guess The Game 🎮

A playful and engaging Flutter guessing game application with flipable cards, multiple categories, and beautiful animations.

## Features ✨

- **🎯 Multiple Categories**: 7 different game categories to choose from
  - 🏳️ Flags
  - 🎯 Logos  
  - 🍕 Food
  - 🥤 Drinks
  - 🏙️ Cities
  - 🎵 Songs
  - 🎤 Voices

- **🃏 Flipable Cards**: Tap cards to flip and reveal answers
- **📱 Slideable Interface**: Swipe through cards with smooth PageView navigation
- **🎨 Beautiful UI**: Gradient backgrounds, animations, and playful design
- **✨ Smooth Animations**: Powered by flutter_animate for delightful interactions
- **🔤 Best Fonts**: Using Google Fonts (Fredoka One & Nunito) for modern typography
- **🌐 Internet Ready**: Uses HTTP package for fetching images and data

## Project Structure 📁

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── game_category.dart    # Category enum with colors
│   └── game_item.dart        # Game item model
├── data/
│   └── game_data.dart        # Sample game data for all categories
├── screens/
│   ├── category_screen.dart  # Category selection screen
│   └── game_screen.dart      # Game play screen with cards
├── widgets/
│   └── flipable_card.dart    # Flipable card widget
└── theme/
    └── app_theme.dart        # App theme configuration
```

## Getting Started 🚀

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK (3.8.1 or higher)

### Installation

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Run the app:**
   ```bash
   flutter run
   ```

## How to Play 🎮

1. **Select a Category**: Choose from 7 different categories on the home screen
2. **View Questions**: Each card shows a question, hint, or image
3. **Flip the Card**: Tap the card to flip and see the answer
4. **Navigate**: Use Previous/Next buttons or swipe to navigate between cards
5. **Complete**: Finish all cards to see the completion screen

## Customization 🎨

### Adding More Categories

Edit `lib/models/game_category.dart` to add new categories:

```dart
newCategory('Category Name', '🎯', Colors.blue),
```

### Adding More Questions

Edit `lib/data/game_data.dart` to add questions to any category:

```dart
GameItem(
  id: 'unique_id',
  question: 'Your question here',
  answer: 'Correct answer',
  hint: 'Optional hint',
  imageUrl: 'Optional image URL',
  options: ['Option 1', 'Option 2', 'Correct answer'],
),
```

### Changing Fonts

Edit `lib/theme/app_theme.dart` to use different Google Fonts:

```dart
GoogleFonts.yourFontName()
```

## Dependencies 📦

- `flip_card: ^0.6.0` - For card flip animations
- `google_fonts: ^6.1.0` - Beautiful typography
- `flutter_animate: ^4.5.0` - Smooth animations
- `http: ^1.2.0` - For network requests

## Future Enhancements 🚀

- [ ] Score tracking system
- [ ] Timer for each question
- [ ] Sound effects
- [ ] Haptic feedback
- [ ] Online leaderboard
- [ ] More categories and questions
- [ ] User-generated content
- [ ] Dark mode toggle
- [ ] Share functionality

## Contributing 🤝

Feel free to contribute by:
- Adding more questions/categories
- Improving UI/UX
- Adding new features
- Fixing bugs
- Improving animations

## License 📄

This project is open source and available for personal and educational use.

---

**Enjoy playing Guess The Game! 🎉**
