# 📱 ZenNote - Aplikasi Catatan Minimalis

**Aplikasi Flutter dengan Estetika Zen yang dirancang untuk pengalaman menulis yang tenang dan fokus.**

## 🎯 Fitur Utama

### Core Features
- ✅ **CRUD Lengkap** - Buat, baca, ubah, hapus catatan
- ✅ **Auto-Save** - Simpan otomatis setiap 2 detik
- ✅ **Local Database** - Sqflite untuk penyimpanan lokal
- ✅ **Search** - Cari catatan berdasarkan judul/konten
- ✅ **Archive** - Arsipkan catatan yang tidak perlu

### UI/UX Features
- ✅ **Focus Mode** - Sembunyikan UI untuk pengalaman menulis penuh
- ✅ **Mood Detection** - Background berubah berdasarkan mood kata kunci
- ✅ **Dark Mode** - Tema gelap minimalis
- ✅ **Zen Aesthetic** - Font Quicksand, padding luas, warna pastel
- ✅ **Responsive Design** - Optimal di berbagai ukuran layar

### Content Features
- ✅ **Timestamp** - Waktu buat & edit terakhir
- ✅ **Trash** - Hapus sementara sebelum delete permanen
- ✅ **Categories** - Organize via Archive
- ✅ **Text Preview** - Preview konten di list

## 📦 Tech Stack

| Aspek | Technology |
|-------|-----------|
| **Framework** | Flutter 3.0+ |
| **State Management** | Provider |
| **Database** | Sqflite |
| **UI Design** | Material Design 3 |
| **Fonts** | Google Fonts (Quicksand) |
| **Storage** | SharedPreferences |
| **Date Format** | Intl |

## 🗂️ Struktur Folder

```
ZenNote/
├── lib/                              # Source code
│   ├── main.dart                    # Entry point
│   ├── theme/
│   │   └── app_theme.dart          # Theme definitions
│   ├── models/
│   │   └── note.dart               # Note data model
│   ├── services/
│   │   └── database_helper.dart    # Database operations
│   ├── providers/
│   │   ├── notes_provider.dart     # Notes state
│   │   └── theme_provider.dart     # Theme state
│   ├── pages/
│   │   ├── home_page.dart          # Daftar catatan
│   │   ├── edit_note_page.dart     # Edit/buat catatan
│   │   ├── archive_page.dart       # Catatan arsip
│   │   ├── trash_page.dart         # Catatan di trash
│   │   └── settings_page.dart      # Pengaturan
│   └── utils/
│       └── mood_detector.dart      # Mood detection
├── pubspec.yaml                     # Dependencies
├── README.md                         # Project overview
├── QUICK_START.md                   # Setup guide
├── IMPLEMENTATION_GUIDE.md          # Technical guide
├── analysis_options.yaml            # Linter config
├── .gitignore                       # Git ignore rules
└── FEATURES.md                      # This file

```

## 🎨 UI/UX Highlights

### Color Palette

**Light Mode:**
```
Background:     #FAFAFA (Putih Pastel)
Primary:        #B8A89E (Cokelat Terang)
Text Primary:   #2C3E50 (Biru Gelap)
Text Secondary: #34495E (Biru Gelap Lebih Terang)
Accent:         #D4C5BD (Cokelat Muda)
```

**Dark Mode:**
```
Background:     #1A1A1A (Hitam Gelap)
Primary:        #9B8B7E (Cokelat)
Text Primary:   #ECEFF1 (Putih)
Text Secondary: #B0BEC5 (Abu-abu Terang)
```

**Mood Colors:**
```
😊 Senang:      #FFF9E6 (Kuning Pastel)
😢 Sedih:       #E0F2FF (Biru Muda)
😠 Marah:       #FFE0E6 (Merah Muda)
😌 Santai:      #E6F9E6 (Hijau Pastel)
😨 Takut:       #EDD5FF (Ungu Pastel)
```

### Typography

- **Font Family**: Quicksand (Google Fonts)
- **Display Large**: 32sp, Weight 300
- **Headline Large**: 24sp, Weight 400
- **Body Large**: 16sp, Weight 400
- **Body Small**: 12sp, Weight 400

### Spacing

- **Default Padding**: 16px
- **Card Padding**: 16px
- **Border Radius**: 12px
- **FAB Border Radius**: 16px

## ⚙️ Konfigurasi

### Dependencies Utama

```yaml
google_fonts: ^6.1.0      # Font
provider: ^6.0.0          # State management
sqflite: ^2.3.0           # Database
path: ^1.8.3              # Path utilities
intl: ^0.19.0             # Date formatting
shared_preferences: ^2.2.0 # User preferences
markdown: ^7.1.0          # Markdown support
```

### Minimum Requirements

- **Flutter**: 3.0.0 atau lebih tinggi
- **Dart**: 3.0.0 atau lebih tinggi
- **Android**: API 21+ (untuk Sqflite)
- **iOS**: iOS 11+ (jika dijalankan di iOS)

## 🚀 Quick Start

### Installation

```bash
# 1. Clone atau buka folder project
cd "d:\SEMESTER 6\SISTEM OPERASI BERBASIS MOBILE\ZenNote"

# 2. Ambil dependencies
flutter pub get

# 3. Jalankan aplikasi
flutter run
```

### First Use

1. **Buat catatan** - Tekan FAB (+)
2. **Ketik konten** - Perhatikan background berubah saat mengetik
3. **Auto-save** - Catatan disimpan otomatis
4. **Search** - Cari dengan search bar
5. **Archive** - Arsipkan catatan yang tidak dibutuhkan
6. **Dark Mode** - Toggle mode gelap di Settings

## 📊 Database Schema

### Table: notes

```sql
CREATE TABLE notes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  createdAt TEXT NOT NULL,
  updatedAt TEXT NOT NULL,
  isArchived INTEGER DEFAULT 0,
  isTrash INTEGER DEFAULT 0,
  moodKeyword TEXT DEFAULT ''
)
```

## 🔄 Feature Workflows

### Create Note
```
FAB (+) → EditNotePage → Input Text → Auto-save → Back
```

### Edit Note
```
HomePage (Tap) → EditNotePage → Modify Text → Auto-save → Back
```

### Search
```
Search Bar → Type Keyword → Real-time Filter → Results
```

### Archive
```
EditNotePage (Menu) → Archive → Removed from Home → Visible in Archive Tab
```

### Trash
```
EditNotePage (Menu) → Delete → Moved to Trash → Can Restore or Delete Permanent
```

### Dark Mode
```
Settings (⚙️) → Toggle Dark Mode → Theme Changes → Persisted in SharedPreferences
```

## 🎯 Mood Detection Keywords

| Mood | Keywords |
|------|----------|
| **Senang** | senang, bahagia, gembira, ceria, senyum, haha, hehe, wah, mantap, keren, seru, fun |
| **Sedih** | sedih, duka, muram, menangis, hiks, terpuruk, kecewa, gagal, rugi, sakit |
| **Marah** | marah, kesal, jengkel, gemas, benci, dendam, ngamuk, kesel, sialan |
| **Santai** | santai, relaks, tenang, nyaman, chill, rileks, damai, pergi, jalan |
| **Takut** | takut, khawatir, cemas, panik, gelisah, deg-deg, tegang, grogi |

## 🎓 Learning Outcomes

Setelah mengembangkan ZenNote, Anda akan memahami:

- ✅ **Stateful & Stateless Widgets** - React to user input
- ✅ **Provider Pattern** - Efficient state management
- ✅ **Local Database** - Sqflite for data persistence
- ✅ **Material Design 3** - Modern UI principles
- ✅ **Async Programming** - Auto-save & database operations
- ✅ **File Organization** - Scalable project structure
- ✅ **Theme Management** - Light/Dark modes
- ✅ **Search & Filter** - Dynamic content filtering

## 🔧 Customization Guide

### Add New Mood

Edit `lib/utils/mood_detector.dart`:

```dart
moodKeywords['optimis'] = ['optimis', 'percaya diri', 'yakin'];
moodColors['optimis'] = Color(0xFFE8F5FF);
```

### Change Theme Colors

Edit `lib/theme/app_theme.dart`:

```dart
colorScheme: const ColorScheme.light(
  primary: Color(0xFFXXXXXX),  // Your color
);
```

### Add Custom Font

Edit `lib/theme/app_theme.dart`:

```dart
textTheme: GoogleFonts.yourFontTextTheme(
  const TextTheme(/* ... */),
),
```

## 📱 Target Platforms

- ✅ **Android** - Primary target
- 🟡 **iOS** - Supported (requires configuration)
- 🟡 **Web** - Possible (requires setup)

## 🐛 Known Limitations

- No offline sync (local only)
- No cloud backup (consider Firebase)
- No rich text editor (markdown ready)
- No file attachments (could be added)

## 🚀 Future Enhancements

- [ ] Cloud Sync (Firebase)
- [ ] Rich Text Editor
- [ ] Image Attachments
- [ ] Tags/Categories
- [ ] Sharing Notes
- [ ] Export to PDF
- [ ] Voice Notes
- [ ] Collaboration

## 📚 Documentation

- **README.md** - Project overview
- **QUICK_START.md** - Setup & first run
- **IMPLEMENTATION_GUIDE.md** - Architecture & detailed code guide
- **FEATURES.md** - This file (feature breakdown)

## 💬 Support & Questions

For technical details, refer to:
1. **IMPLEMENTATION_GUIDE.md** - Architecture overview
2. **QUICK_START.md** - Common issues & solutions
3. Flutter Docs - https://flutter.dev/docs

## 📄 License

This project is created for educational purposes.

---

**Built with ❤️ using Flutter | ZenNote v1.0.0**
