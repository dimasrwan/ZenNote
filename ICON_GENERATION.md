# 🚀 ZenNote Icon Generation Guide

## Quick Setup (1 Menit)

### Step 1: Prepare Logo Image
```bash
# Logo SVG sudah ada di:
# assets/logo/icon.svg

# Konversi ke PNG 512x512 px
# Online: https://cloudconvert.com/ atau https://convertio.co/
# Atau gunakan Inkscape (free)
```

### Step 2: Place PNG File
```bash
# Copy file PNG ke:
# assets/logo/icon.png

# Structure:
# assets/
# └── logo/
#     ├── icon.svg
#     └── icon.png (512x512px)
```

### Step 3: Generate Icons
```bash
# Run flutter launcher icons generator
flutter pub run flutter_launcher_icons:main
```

### Step 4: Rebuild
```bash
flutter clean
flutter pub get
flutter run
```

## 📦 What Gets Generated

`flutter_launcher_icons` akan auto-generate:

```
android/app/src/main/res/
├── mipmap-ldpi/
│   ├── launcher_icon.png (36x36)
│   └── launcher_icon_round.png (36x36)
├── mipmap-mdpi/
│   ├── launcher_icon.png (48x48)
│   └── launcher_icon_round.png (48x48)
├── mipmap-hdpi/
│   ├── launcher_icon.png (72x72)
│   └── launcher_icon_round.png (72x72)
├── mipmap-xhdpi/
│   ├── launcher_icon.png (96x96)
│   └── launcher_icon_round.png (96x96)
├── mipmap-xxhdpi/
│   ├── launcher_icon.png (144x144)
│   └── launcher_icon_round.png (144x144)
└── mipmap-xxxhdpi/
    ├── launcher_icon.png (192x192)
    └── launcher_icon_round.png (192x192)
```

## 🎨 Logo Design

**ZenNote Logo Concept:**
- Minimalist zen circle dengan note lines
- Warna: Cokelat pastel (#B8A89E)
- Size: 512x512px (akan di-scale otomatis)
- Background: Transparent atau #FAFAFA

## 📝 Alternative Tools

Jika `flutter_launcher_icons` tidak work, gunakan:

### Option 1: Image Magick
```bash
# Install
choco install imagemagick  # Windows
brew install imagemagick   # Mac
sudo apt install imagemagick  # Linux

# Convert
magick convert assets/logo/icon.png -resize 192x192 android/app/src/main/res/mipmap-xxxhdpi/launcher_icon.png
```

### Option 2: Online Tools
- https://romannurik.github.io/AndroidAssetStudio/icons-launcher.html
- Upload logo → Download semua ukuran

### Option 3: Manual Resize (Photoshop/Inkscape)
1. Open icon.svg
2. Export untuk setiap size
3. Place di mipmap folders

## ✅ Verification

Setelah setup, verify dengan:

```bash
# Check file ada
ls -R android/app/src/main/res/mipmap-*/

# Atau di file explorer
# android/app/src/main/res/ harus ada folder:
# - mipmap-ldpi (36x36)
# - mipmap-mdpi (48x48)
# - mipmap-hdpi (72x72)
# - mipmap-xhdpi (96x96)
# - mipmap-xxhdpi (144x144)
# - mipmap-xxxhdpi (192x192)
```

## 🐛 Troubleshooting

### Error: "image_path not found"
```
→ Ensure assets/logo/icon.png exists
→ Path harus relative dari pubspec.yaml
→ Cek format: PNG 512x512px, bukan SVG
```

### Error: "file not found" saat pub run
```
→ Run: flutter pub get
→ Run: flutter pub upgrade
→ Delete pubspec.lock → pub get lagi
```

### Icons tidak muncul di launcher
```
→ Clean build:
   flutter clean
   flutter pub get
   flutter run
→ Reinstall APK di device
→ Check app manager → app info → icon
```

### Icon tetap default Flutter logo
```
→ Verify android/app/src/main/AndroidManifest.xml
→ Check label: android:label="ZenNote"
→ Check icon: android:icon="@mipmap/launcher_icon"
→ Cek folder: android/app/src/main/res/mipmap-xxxhdpi/
→ Must be named: launcher_icon.png (bukan ic_launcher)
```

## 🖼️ SVG to PNG Conversion (Step by Step)

### Using CloudConvert (Web - Easiest)
1. Buka https://cloudconvert.com/
2. Click "Select File" → choose `assets/logo/icon.svg`
3. Format output: PNG
4. Settings:
   - Width: 512px
   - Height: 512px
   - Quality: 100%
5. Click "Convert"
6. Download hasil → save ke `assets/logo/icon.png`

### Using Inkscape (Desktop - Free)
1. Download dari https://inkscape.org/
2. Open `assets/logo/icon.svg`
3. File → Export As
4. Format: PNG Image
5. Width: 512, Height: 512
6. Export → Save ke `assets/logo/icon.png`

### Using Online SVG Converter
- https://image.online-convert.com/convert-to-png
- https://convertio.co/svg-png/
- Same process: upload SVG → download PNG (512x512)

## 📚 Additional Resources

- Flutter Launcher Icons Docs: https://pub.dev/packages/flutter_launcher_icons
- Android Asset Studio: https://romannurik.github.io/AndroidAssetStudio/
- Material Design Icons: https://fonts.google.com/icons
- Android Icon Guidelines: https://developer.android.com/guide/practices/ui_guidelines/icon_design

---

**After following this guide, ZenNote app will display:**
- ✅ App Name: "ZenNote"
- ✅ App Icon: Your custom logo
- ✅ On launcher: Icon muncul untuk semua device sizes

Happy branding! 🎨
