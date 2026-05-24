# 🚀 Quick Start Guide - ZenNote

Panduan cepat untuk menjalankan ZenNote di Android Studio dalam 5 menit.

## ✅ Prerequisites

Pastikan sudah terinstall:
- ✅ Flutter SDK (v3.0+)
- ✅ Android Studio atau VS Code
- ✅ Android Emulator atau Physical Device
- ✅ Git (opsional)

---

## 📋 Step-by-Step Setup

### 1. **Buka Folder Project**

```bash
# Buka Android Studio
# File → Open → Pilih folder:
# d:\SEMESTER 6\SISTEM OPERASI BERBASIS MOBILE\ZenNote

# Atau via terminal
cd "d:\SEMESTER 6\SISTEM OPERASI BERBASIS MOBILE\ZenNote"
```

### 2. **Ambil Dependencies**

```bash
# Di terminal Android Studio (atau Command Prompt)
flutter pub get

# Atau via Android Studio menu:
# Tools → Flutter → Flutter Pub Get
```

**Output yang diharapkan:**
```
Running "flutter pub get" in ZenNote...
Resolving dependencies...
+ google_fonts 6.1.0
+ provider 6.0.0
+ sqflite 2.3.0
+ path 1.8.3
+ intl 0.19.0
+ shared_preferences 2.2.0
+ markdown 7.1.0
...
Got dependencies in 20s.
```

### 3. **Jalankan Aplikasi**

```bash
# Option A: Via Terminal
flutter run

# Option B: Via Android Studio
# Click Run button (green play icon)

# Option C: Debug mode dengan hot reload
flutter run -d <device_id>
```

**Expected Output:**
```
Running "flutter pub get"...
Running Gradle task 'assembleDebug'...
✓ Built build/app/outputs/apk/debug/app-debug.apk (16.9MB)
Installing build/app/outputs/apk/debug/app-debug.apk...
Debug service listening on ws://127.0.0.1:12345
Syncing files to device...

🔥  To hot reload changes while running, press "r". To hot restart (and rebuild state), press "R".
For a full help menu, press "h". press "w" to print the widget tree.
```

Jika berhasil, aplikasi akan terbuka di emulator/device! ✨

---

## 🎯 First Steps dalam Aplikasi

### ✍️ Buat Catatan Pertama

1. **Tekan tombol `+` (FAB)** di kanan bawah
2. **Ketik judul**: "Catatan Pertamaku"
3. **Ketik konten**: "Selamat datang di ZenNote! Ini adalah catatan minimalis dengan mood detection."
4. **Tekan tombol `Simpan`**
5. **Perhatikan**: Background berubah ke warna yang berbeda saat mengetik!

### 🔍 Test Search Feature

1. Kembali ke halaman utama
2. Ketik di search bar: "selamat"
3. Catatan akan ditampilkan otomatis

### 🌙 Test Dark Mode

1. Tekan ikon **gear** (⚙️) di kanan atas
2. Toggle **Mode Gelap**
3. Aplikasi akan berubah ke tema gelap instan

### 📌 Test Archive

1. Tap catatan yang dibuat
2. Tekan menu (3 titik) → **Arsipkan**
3. Kembali ke home, catatan akan hilang
4. Tekan tab **Arsip** untuk melihatnya

### 🗑️ Test Trash

1. Buka catatan dari tab **Arsip**
2. Tekan menu → **Hapus**
3. Catatan pindah ke tab **Trash**
4. Di tab **Trash**, tekan menu note → **Pulihkan** untuk restore

---

## 🔧 Troubleshooting

### ❌ Error: "Platform exception: MissingPluginException"

**Solusi:**
```bash
# Clean dan rebuild
flutter clean
flutter pub get
flutter run
```

### ❌ Error: "Android SDK not found"

**Solusi:**
```bash
# Set ANDROID_HOME
# Windows (PowerShell):
$env:ANDROID_HOME = "C:\Users\<username>\AppData\Local\Android\Sdk"

# Atau set permanent di Environment Variables
```

### ❌ Database Error / Notes tidak muncul

**Solusi:**
```bash
# Uninstall app dari device
adb uninstall com.example.zen_note

# Rebuild
flutter run
```

### ❌ Hot reload tidak jalan

**Solusi:**
```bash
# Gunakan Hot Restart (R) bukan Hot Reload (r)
# Atau restart aplikasi full
flutter run
```

### ❌ Error saat flutter pub get

**Solusi:**
```bash
# Update Flutter & Dart SDK
flutter upgrade

# Clear pub cache
flutter pub cache repair

# Coba lagi
flutter pub get
```

---

## 📱 Emulator Setup (Jika belum ada)

### Android Emulator

```bash
# List available emulators
flutter emulators

# Launch emulator
flutter emulators --launch <emulator_name>

# Atau dari Android Studio:
# AVD Manager → Select device → Launch
```

### Physical Device (Android)

```bash
# Enable USB Debugging:
# Settings → Developer Options → USB Debugging (ON)

# Connect via USB cable, then:
flutter devices

# Run on device
flutter run -d <device_id>
```

---

## 🎨 Customize untuk Pengembangan

### Mengubah Warna Tema

Edit `lib/theme/app_theme.dart`:

```dart
// Light theme
colorScheme: const ColorScheme.light(
  primary: Color(0xFFB8A89E),  // Ubah warna ini
  secondary: Color(0xFFD4C5BD),
  // ...
),
```

### Menambah Mood Baru

Edit `lib/utils/mood_detector.dart`:

```dart
static const Map<String, List<String>> moodKeywords = {
  'bahagia': ['bahagia', 'gembira', 'ceria'],  // Tambah mood baru
  // ...
};

static const Map<String, Color> moodColors = {
  'bahagia': Color(0xFFFFE6B6),  // Warna untuk mood baru
  // ...
};
```

### Mengganti Font

Edit `lib/theme/app_theme.dart`:

```dart
// Dari Quicksand ke Poppins
textTheme: GoogleFonts.poppinsTextTheme(  // Ubah ini
  const TextTheme(
    // ...
  ),
),
```

---

## 📊 Project Structure Overview

```
lib/
├── main.dart                    ← Entry point, apps configuration
├── pages/
│   ├── home_page.dart          ← Daftar catatan + search
│   ├── edit_note_page.dart     ← Buat/edit catatan + focus mode
│   ├── archive_page.dart       ← Catatan arsip
│   ├── trash_page.dart         ← Catatan di trash
│   └── settings_page.dart      ← Pengaturan + dark mode
├── models/
│   └── note.dart               ← Data model
├── services/
│   └── database_helper.dart    ← Database operations (Sqflite)
├── providers/
│   ├── notes_provider.dart     ← Notes state management
│   └── theme_provider.dart     ← Theme state management
├── theme/
│   └── app_theme.dart          ← Light & dark theme
└── utils/
    └── mood_detector.dart      ← Mood detection logic
```

---

## 🔥 Hot Reload Features

Saat development, gunakan hot reload untuk testing:

```bash
# Terminal akan menampilkan:
# [1] hot reload
# [r] hot reload
# [R] hot restart
# [w] widget tree
# [t] tracker toggle (WidgetTracker)
# [L] widget state
# [S] ScreenManager
# [P] PerformanceOverlay
# [i] toggle isolate inspector
# [p] toggle performance monitor
# [M] toggle Material Grid
# [U] toggle up/down navigation
# [o] open DevTools
# [O] open DevTools (server mode)
# [q] quit (terminate the app on exit)
```

**Contoh Hot Reload:**
1. Edit `lib/theme/app_theme.dart`
2. Change primary color
3. Tekan `r` di terminal
4. Color berubah instantly tanpa restart app!

---

## ✨ Tips & Tricks

### ✅ Gunakan `-v` untuk verbose logging
```bash
flutter run -v  # Lihat detail error
```

### ✅ Rebuild APK untuk testing
```bash
flutter build apk --debug  # Build APK untuk testing
flutter build apk --release  # Build APK untuk production
```

### ✅ Inspect database
```bash
# Via adb shell
adb shell
cd /data/data/com.example.zen_note/databases/
sqlite3 zennote.db
.tables
SELECT * FROM notes;
.quit
exit
```

### ✅ Clear app data
```bash
adb shell pm clear com.example.zen_note
```

---

## 📚 Dokumentasi Lengkap

- **README.md** - Overview & fitur
- **IMPLEMENTATION_GUIDE.md** - Arsitektur & detail implementasi
- **pubspec.yaml** - Dependencies & version info

---

## 🎓 Pembelajaran Lebih Lanjut

### Topik yang digunakan di ZenNote:
- ✅ **Stateful & Stateless Widgets**
- ✅ **Provider Pattern** (State Management)
- ✅ **Sqflite** (Local Database)
- ✅ **Material Design 3**
- ✅ **Async/Await** (Auto-save)
- ✅ **Google Fonts**
- ✅ **SharedPreferences**

### Resources:
- Flutter Docs: https://flutter.dev/docs
- Provider Package: https://pub.dev/packages/provider
- Sqflite: https://pub.dev/packages/sqflite
- Material Design: https://material.io/design

---

## 🎉 Selamat!

Anda sudah berhasil menjalankan ZenNote! 

Sekarang Anda bisa:
- ✅ Membuat & mengedit catatan
- ✅ Search & organize catatan
- ✅ Toggle dark mode
- ✅ Explore code & learn

**Happy coding! 🚀**

---

**For issues atau questions, lihat IMPLEMENTATION_GUIDE.md untuk detail teknis.**
