# 🚀 Quick App Icon Setup - 5 Minutes!

## The Problem
Your app is still showing the default Flutter logo. Let's fix it!

## Solution: Create a Simple Icon

### Step 1: Create Icon Image (Choose ONE method)

#### **Method A: Use Online Tool (Easiest - 2 minutes)**
1. Go to: https://www.canva.com/ or https://www.figma.com/
2. Create a **1024x1024** design
3. Add:
   - Purple/pink gradient background
   - Large game controller emoji 🎮 or question mark ❓ in center
   - Or text "G" or "?" in white
4. Export as PNG
5. Save as `assets/icon/icon.png`

#### **Method B: Use AppIcon Generator (Easiest - 1 minute)**
1. Go to: https://www.appicon.co/
2. Upload ANY image (even a screenshot)
3. Click "Generate"
4. Download the "1024.png" file
5. Save as `assets/icon/icon.png`

#### **Method C: Use Text/Emoji (Fastest)**
1. Open any image editor (Paint, GIMP, Photoshop)
2. Create **1024x1024** new image
3. Fill with purple color (#9C27B0)
4. Add large white text: "G?" or "GTG"
5. Save as PNG: `assets/icon/icon.png`

### Step 2: Create Folder Structure

```bash
mkdir -p assets/icon
```

Then move your `icon.png` file to `assets/icon/icon.png`

### Step 3: Create Foreground Icon (Same or Different)

Copy your `icon.png` to `icon_foreground.png`:
```bash
# On Windows:
copy assets\icon\icon.png assets\icon\icon_foreground.png

# On Mac/Linux:
cp assets/icon/icon.png assets/icon/icon_foreground.png
```

OR create a new foreground image with transparent background:
- Same design but with transparent background
- Keep content in center 80% of image

### Step 4: Generate Icons

Run these commands:

```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

### Step 5: Rebuild App

**IMPORTANT:** You must uninstall the old app and rebuild:

```bash
flutter clean
flutter pub get
flutter run
```

**OR** manually:
1. Uninstall "Guess The Game" from your device
2. Run `flutter run` again

---

## ⚠️ Troubleshooting

### Icons still not changing?
1. **Uninstall the app completely** from your device
2. Run `flutter clean`
3. Run `flutter pub get`
4. Run `flutter run`
5. If still not working, restart your device

### Icon file not found error?
- Make sure file is at: `assets/icon/icon.png`
- File must be exactly 1024x1024 pixels
- File must be PNG format

### Want to use same icon for both?
Edit `pubspec.yaml`:
```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon/icon.png"
  adaptive_icon_background: "#9C27B0"
  adaptive_icon_foreground: "assets/icon/icon.png"  # Same file
```

---

## 🎨 Quick Design Ideas

### Option 1: Simple Question Mark
- Purple background (#9C27B0)
- Large white "?" in center
- Bold, rounded font

### Option 2: Game Controller
- Gradient background (purple to pink)
- Game controller emoji 🎮 or icon
- White circle around it

### Option 3: Letters "GTG"
- Colorful gradient background
- Bold white letters "GTG"
- Rounded, playful style

---

## ✅ Verification

After setup, check:
1. Uninstall old app
2. Rebuild app
3. Check home screen - should show new icon
4. App name should be "Guess The Game"

---

**Need help?** Check `ICON_SETUP_INSTRUCTIONS.md` for detailed guide.

