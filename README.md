# ZenNote - Aplikasi Catatan Minimalis dengan Estetika Zen

Aplikasi Flutter yang dirancang dengan konsep minimalis dan Zen aesthetic untuk pengalaman menulis catatan yang tenang dan fokus.

## 🎨 Fitur Utama

### 1. **UI/UX dengan Estetika Zen**
- Font Quicksand yang bersih dan elegan dari Google Fonts
- Padding luas untuk ruang bernafas visual
- Palet warna pastel yang menenangkan
- Desain minimalis tanpa distraksi

### 2. **Focus Mode**
- Toggle untuk mode fokus saat mengetik
- AppBar dan navigasi menghilang secara otomatis
- Layar penuh untuk konten catatan
- Pengalaman menulis yang immersive

### 3. **Mood-Based Background**
- Deteksi mood berdasarkan kata kunci dalam catatan
- Background berubah warna secara halus sesuai mood:
  - 😊 **Senang**: Kuning pastel (#FFF9E6)
  - 😢 **Sedih**: Biru muda pastel (#E0F2FF)
  - 😠 **Marah**: Merah muda pastel (#FFE0E6)
  - 😌 **Santai**: Hijau pastel (#E6F9E6)
  - 😨 **Takut**: Ungu pastel (#EDD5FF)

### 4. **Database Lokal (Sqflite)**
- CRUD lengkap (Create, Read, Update, Delete)
- Auto-save setiap 2 detik tanpa perubahan
- Catatan tersimpan secara otomatis di database lokal
- Tidak memerlukan koneksi internet

### 5. **Fitur Search & Archive**
- Cari catatan berdasarkan judul atau konten
- Arsipkan catatan yang tidak perlu ditampilkan
- Trash untuk catatan yang dihapus sementara
- Restore dari trash dengan mudah

### 6. **Timestamp**
- Waktu pembuatan catatan
- Waktu edit terakhir
- Format tanggal/waktu yang mudah dibaca

### 7. **Dark Mode**
- Dukungan penuh untuk tema gelap
- Toggle di pengaturan
- Mempertahankan estetika minimalis di dark mode

## 📁 Struktur File

```
ZenNote/
├── lib/
│   ├── main.dart                    # Entry point aplikasi
│   ├── theme/
│   │   └── app_theme.dart          # Tema light & dark
│   ├── models/
│   │   └── note.dart               # Model catatan
│   ├── services/
│   │   └── database_helper.dart    # Database Sqflite
│   ├── providers/
│   │   ├── notes_provider.dart     # Provider untuk state catatan
│   │   └── theme_provider.dart     # Provider untuk tema
│   ├── pages/
│   │   ├── home_page.dart          # Halaman utama
│   │   ├── edit_note_page.dart     # Halaman edit/buat catatan
│   │   ├── archive_page.dart       # Halaman arsip
│   │   ├── trash_page.dart         # Halaman trash
│   │   └── settings_page.dart      # Halaman pengaturan
│   └── utils/
│       └── mood_detector.dart      # Deteksi mood & warna
├── pubspec.yaml                     # Dependencies
└── README.md
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0 atau lebih tinggi
- Android Studio atau Xcode (untuk emulator)
- Dart SDK

### Instalasi & Setup

1. **Clone atau buka project**
   ```bash
   cd "d:\SEMESTER 6\SISTEM OPERASI BERBASIS MOBILE\ZenNote"
   ```

2. **Ambil dependencies**
   ```bash
   flutter pub get
   ```

3. **Jalankan aplikasi**
   ```bash
   flutter run
   ```

### Dependencies yang Diinstall
```yaml
# Dari pubspec.yaml:
- google_fonts: UI dengan font Quicksand
- provider: State management
- sqflite: Database lokal
- path: Path untuk database
- intl: Format tanggal/waktu
- markdown: Support markdown (siap untuk ekspansi)
- shared_preferences: Simpan preferensi user (dark mode)
- cupertino_icons: Icons
```

## 📝 Cara Menggunakan

### Membuat Catatan Baru
1. Tekan tombol **+** di kanan bawah
2. Masukkan judul dan konten
3. Tekan **Simpan**
4. Catatan akan tersimpan otomatis setiap 2 detik

### Focus Mode
1. Di halaman edit catatan, tekan ikon fullscreen di AppBar
2. AppBar akan hilang untuk pengalaman menulis penuh
3. Tekan ikon fullscreen kembali untuk keluar focus mode

### Search Catatan
1. Di halaman utama, gunakan search bar di atas
2. Ketik kata kunci
3. Catatan yang cocok akan ditampilkan secara real-time

### Archive Catatan
1. Buka catatan yang ingin diarsipkan
2. Tekan menu (3 titik) → **Arsipkan**
3. Catatan akan pindah ke tab **Arsip**

### Delete/Trash
1. Buka catatan dan tekan menu → **Hapus**
2. Catatan akan pindah ke **Trash**
3. Di Trash, Anda bisa **Pulihkan** atau **Hapus Permanen**

### Dark Mode
1. Buka **Pengaturan** (ikon gear)
2. Toggle **Mode Gelap**
3. Tema akan berubah secara instan

## 💾 Data Persistence

- Semua catatan disimpan di database lokal Sqflite
- Data tidak dihapus sampai Anda menghapus aplikasi atau via aplikasi
- Auto-save aktif setiap kali Anda berhenti mengetik
- Preferensi tema disimpan di SharedPreferences

## 🎯 Fitur Lanjutan (Ready for Expansion)

- **Markdown Support**: Sudah siap import markdown package
- **Export**: Bisa ditambahkan untuk export ke PDF/Text
- **Cloud Sync**: Bisa diperluas dengan Firebase
- **Sharing**: Fitur share catatan bisa ditambahkan
- **Tags/Categories**: Kategorisasi catatan

## 🐛 Troubleshooting

### Error "Database locked"
- Restart aplikasi
- Pastikan hanya 1 instance aplikasi yang berjalan

### Catatan tidak tersimpan
- Pastikan Sqflite package terinstall: `flutter pub get`
- Check file permissions di device

### Dark mode tidak menyimpan
- Pastikan shared_preferences terinstall
- Bersihkan cache: `flutter clean` → `flutter pub get`

## 📱 Kompatibilitas

- **Android**: 5.0 dan lebih tinggi
- **iOS**: iOS 11 dan lebih tinggi (jika dijalankan di iOS)
- **Web**: Memerlukan konfigurasi tambahan

## 👨‍💻 Development

### Menjalankan dengan debug print
```bash
flutter run -v
```

### Build APK
```bash
flutter build apk --release
```

### Build App Bundle (untuk Play Store)
```bash
flutter build appbundle --release
```

## 📄 Lisensi

Project ini dibuat untuk tujuan pembelajaran dan pendidikan.

## 🙏 Credits

- **Font**: Google Fonts - Quicksand
- **Framework**: Flutter
- **Database**: Sqflite
- **State Management**: Provider

---

**Dibuat dengan ❤️ untuk pengalaman menulis yang zen dan minimalis.**
