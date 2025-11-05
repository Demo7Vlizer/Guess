# Logo & App Icon Setup Guide 🎨

## App Name
**"Guess The Game"** - The official name for your guessing game application.

## Logo Design

The app uses an animated game controller emoji (🎮) as the main logo element in the splash screen, but you can replace it with a custom logo image.

### Recommended Logo Specifications

1. **Format**: PNG with transparent background
2. **Size**: 1024x1024 pixels (square)
3. **Style**: Playful, colorful, matches the app's vibrant theme
4. **Design Elements**:
   - Game/quiz theme (cards, question marks, brain, etc.)
   - Bright colors (purple, blue, pink, yellow)
   - Rounded, friendly appearance
   - Works well on gradient backgrounds

### Logo Placement in Splash Screen

The splash screen currently displays the 🎮 emoji in a circular white container. To use a custom logo:

1. **Add your logo image** to `assets/images/logo.png`
2. **Update `splash_screen.dart`** line ~80:
   ```dart
   // Replace this:
   const Text('🎮', style: TextStyle(fontSize: 80))
   
   // With this:
   Image.asset('assets/images/logo.png', width: 80, height: 80)
   ```

## App Icon Setup

### Using Flutter Launcher Icons Package

1. **Add the package** to `pubspec.yaml`:
   ```yaml
   dev_dependencies:
     flutter_launcher_icons: ^0.13.1
   ```

2. **Configure the icon** in `pubspec.yaml`:
   ```yaml
   flutter_launcher_icons:
     android: true
     ios: true
     image_path: "assets/icon/icon.png"  # Your 1024x1024 icon
     adaptive_icon_background: "#9C27B0"  # Purple background
     adaptive_icon_foreground: "assets/icon/icon_foreground.png"
   ```

3. **Run the generator**:
   ```bash
   flutter pub get
   flutter pub run flutter_launcher_icons
   ```

### Manual Icon Setup

#### Android
1. Create icons in these sizes:
   - `mipmap-mdpi`: 48x48
   - `mipmap-hdpi`: 72x72
   - `mipmap-xhdpi`: 96x96
   - `mipmap-xxhdpi`: 144x144
   - `mipmap-xxxhdpi`: 192x192

2. Place them in `android/app/src/main/res/` respective folders
3. Replace `ic_launcher.png` in each folder

#### iOS
1. Create a 1024x1024 icon
2. Name it `Icon-App-1024x1024@1x.png`
3. Place it in `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
4. Update `Contents.json` if needed

### Icon Design Guidelines

- **Size**: 1024x1024 pixels minimum
- **Format**: PNG with no transparency (for app icon)
- **Safe Zone**: Keep important content within 80% of the icon (safe area)
- **Colors**: Use vibrant colors matching your app theme
- **Style**: 
  - Rounded corners (iOS automatically adds them)
  - Simple, recognizable design
  - Game/quiz theme elements
  - Works well at small sizes

## Quick Logo Ideas 💡

### Option 1: Game Controller
- Game controller icon with question mark overlay
- Colorful gradient background

### Option 2: Card with Brain
- Playing card with brain/mind icon
- Represents "thinking" and "guessing"

### Option 3: Question Mark
- Stylized question mark
- Multiple colors representing different categories
- Playful, rounded design

### Option 4: Light Bulb
- Light bulb (idea/thinking)
- Surrounded by colorful elements
- Represents enlightenment/answers

## Current Splash Screen Features

✨ **Animated Elements**:
- Pulsing circular borders around the logo
- Scale and fade animations
- Shimmer effects on text
- Smooth transitions

🎨 **Design**:
- Gradient background (purple → blue → pink → orange)
- White circular container with shadow
- Bold, playful typography
- Loading indicator

## Need Help?

If you need help creating a logo:
1. Use online tools like Canva, Figma, or Adobe Express
2. Hire a designer on Fiverr or Upwork
3. Use AI image generators (DALL-E, Midjourney)
4. Use free icon libraries (Flaticon, Icons8)

---

**Note**: The current implementation uses emoji as a placeholder. For a professional app, replace it with a custom logo image.

