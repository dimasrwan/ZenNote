# 🎨 ZenNote Logo & Icon Setup Guide

## Logo Design

Logo ZenNote dirancang dengan **Zen Aesthetic**:

- ✅ Minimalist design
- ✅ Warna cokelat pastel (#B8A89E) - sesuai theme
- ✅ Kombinasi: Zen circle + note lines
- ✅ Elegant & simple

## 📁 File Location

```
assets/
└── logo/
    ├── icon.svg           (SVG source - editable)
    └── icon.png           (PNG untuk launcher)
```

## 🔧 Setup Steps

### 1. Convert SVG to PNG

**Option A: Online Tool**

1. Buka https://cloudconvert.com/ atau https://convertio.co/
2. Upload `assets/logo/icon.svg`
3. Convert to PNG
4. Download semua ukuran:
   - 192x192px (mdpi)
   - 384x384px (xhdpi)
   - 512x512px (xxhdpi)

**Option B: ImageMagick (Command Line)**

```bash
# Install ImageMagick
# Convert SVG to PNG
magick convert -density 150 assets/logo/icon.svg -resize 512x512 assets/logo/icon.png
```

**Option C: Adobe Illustrator / Inkscape**

1. Buka `icon.svg` di Inkscape (free)
2. Export as PNG (512x512px)
3. Save ke `assets/logo/icon.png`

### 2. Generate Android Icons

Setelah file `assets/logo/icon.png` sudah ada, jalankan:

```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

Ini akan auto-generate semua ukuran icon untuk Android:

- mipmap-mdpi (48x48)
- mipmap-hdpi (72x72)
- mipmap-xhdpi (96x96)
- mipmap-xxhdpi (144x144)
- mipmap-xxxhdpi (192x192)

### 3. Update App Name

App name sudah diset ke "ZenNote" di:

- ✅ `pubspec.yaml`
- ✅ `android/app/build.gradle`
- ✅ `android/app/src/main/AndroidManifest.xml`

### 4. Verify

Setelah setup, rebuild aplikasi:

```bash
flutter clean
flutter pub get
flutter run
```

App akan menampilkan:

- ✅ Nama: "ZenNote"
- ✅ Icon: Logo yang sudah dibuat

## 📱 Icon Specifications

| Device      | Size    | Location          |
| ----------- | ------- | ----------------- |
| **ldpi**    | 36x36   | `mipmap-ldpi/`    |
| **mdpi**    | 48x48   | `mipmap-mdpi/`    |
| **hdpi**    | 72x72   | `mipmap-hdpi/`    |
| **xhdpi**   | 96x96   | `mipmap-xhdpi/`   |
| **xxhdpi**  | 144x144 | `mipmap-xxhdpi/`  |
| **xxxhdpi** | 192x192 | `mipmap-xxxhdpi/` |

## 🎯 Logo Customization

Jika ingin mengubah logo:

1. Edit `assets/logo/icon.svg` (teks editor)
2. Ubah warna: Ganti `#B8A89E` dengan warna lain
3. Ubah design: Edit SVG paths & shapes
4. Convert ke PNG & regenerate icons

**Warna Theme Recommendations:**

- Primary: `#B8A89E` (Cokelat - default)
- Accent: `#D4C5BD` (Cokelat muda)
- Dark: `#9B8B7E` (Cokelat gelap)

## ✅ Quick Checklist

- [ ] Download/convert SVG to PNG
- [ ] Place PNG di `assets/logo/icon.png`
- [ ] Run `flutter pub run flutter_launcher_icons`
- [ ] Run `flutter clean && flutter pub get`
- [ ] Run `flutter run`
- [ ] Verify icon muncul di launcher
- [ ] Verify app name "ZenNote" muncul

## 🖼️ Logo Preview

```
╔═══════════════════════════════════════╗
║                                       ║
║            ◯ ○ ◯                     ║
║          /  │  \                     ║
║         ╱   ●   ╲                    ║
║                                       ║
║        ─────────────                 ║
║        ─────────                     ║
║        ─────                         ║
║                                       ║
║   Zen Aesthetic Note-Taking App      ║
║                                       ║
╚═══════════════════════════════════════╝
```

## 📚 Resources

- Flutter Launcher Icons: https://pub.dev/packages/flutter_launcher_icons
- SVG to PNG Converters:
  - CloudConvert: https://cloudconvert.com/
  - Convertio: https://convertio.co/
  - Inkscape: https://inkscape.org/ (free desktop app)
- Android Icon Guidelines: https://developer.android.com/guide/practices/ui_guidelines/icon_design

---

**Logo & icon setup complete! 🎉**
