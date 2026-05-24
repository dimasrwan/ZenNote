# ZenNote - Implementation Guide

Panduan lengkap tentang implementasi dan arsitektur aplikasi ZenNote.

## 📚 Daftar Isi

1. [Arsitektur Aplikasi](#arsitektur-aplikasi)
2. [Komponen Utama](#komponen-utama)
3. [Fitur Detail](#fitur-detail)
4. [Database Schema](#database-schema)
5. [State Management](#state-management)
6. [Customization](#customization)

---

## 🏗️ Arsitektur Aplikasi

### Pattern yang Digunakan

ZenNote menggunakan **Provider Pattern** untuk state management dan **MVC-like Structure** dengan pemisahan yang jelas:

```
┌─────────────────────────────────────────┐
│           UI Layer (Pages)              │
│  - HomePage                             │
│  - EditNotePage                         │
│  - ArchivePage, TrashPage, SettingsPage │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│      Provider Layer (State)             │
│  - NotesProvider (CRUD Logic)           │
│  - ThemeProvider (Theme Management)     │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│      Service Layer (Business Logic)     │
│  - DatabaseHelper (Sqflite)             │
│  - MoodDetector (Mood Logic)            │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│      Data Layer (Models)                │
│  - Note Model                           │
└─────────────────────────────────────────┘
```

---

## 🧩 Komponen Utama

### 1. **Models** (`lib/models/note.dart`)

```dart
class Note {
  final int? id;           // ID unik dari database
  final String title;      // Judul catatan
  final String content;    // Konten catatan
  final DateTime createdAt;    // Waktu dibuat
  final DateTime updatedAt;    // Waktu edit terakhir
  final bool isArchived;   // Status arsip
  final bool isTrash;      // Status trash
  final String moodKeyword; // Mood terdeteksi
}
```

**Metode Penting:**
- `toMap()`: Konversi ke Map untuk database
- `fromMap()`: Buat Note dari Map database
- `copyWith()`: Membuat copy dengan field tertentu berubah

### 2. **Database Helper** (`lib/services/database_helper.dart`)

Menggunakan **Sqflite** untuk database lokal dengan operasi CRUD:

```dart
// CREATE
Future<int> insertNote(Note note)

// READ
Future<List<Note>> getAllNotes()
Future<Note?> getNoteById(int id)
Future<List<Note>> searchNotes(String keyword)

// UPDATE
Future<int> updateNote(Note note)
Future<int> archiveNote(int id, bool isArchived)

// DELETE
Future<int> deleteNote(int id)
Future<int> emptyTrash()
```

**Database Schema:**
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

### 3. **Providers** (State Management)

#### NotesProvider (`lib/providers/notes_provider.dart`)

Mengelola state catatan dengan ChangeNotifier:

```dart
class NotesProvider extends ChangeNotifier {
  List<Note> _notes = [];
  List<Note> _archivedNotes = [];
  List<Note> _trashNotes = [];
  List<Note> _searchResults = [];
  bool _isSearching = false;
}
```

**Fitur:**
- Auto-load notes saat app start
- Real-time search
- Archive/Unarchive
- Move to trash & restore
- Permanent delete

#### ThemeProvider (`lib/providers/theme_provider.dart`)

Mengelola dark mode dengan persistence:

```dart
class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  late SharedPreferences _preferences;

  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
    _isDarkMode = _preferences.getBool('isDarkMode') ?? false;
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _preferences.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }
}
```

### 4. **Mood Detector** (`lib/utils/mood_detector.dart`)

Deteksi mood berdasarkan kata kunci dan menentukan warna background:

```dart
class MoodDetector {
  static const Map<String, List<String>> moodKeywords = {
    'senang': ['senang', 'bahagia', 'gembira', 'ceria', ...],
    'sedih': ['sedih', 'duka', 'muram', ...],
    // ... mood lainnya
  };

  static String detectMood(String text) {
    // Iterate through keywords dan return mood
  }

  static Color getMoodColor(String mood) {
    // Return warna pastel sesuai mood
  }
}
```

**Mapping Mood ke Warna:**
- senang → Kuning (#FFF9E6)
- sedih → Biru muda (#E0F2FF)
- marah → Merah muda (#FFE0E6)
- santai → Hijau (#E6F9E6)
- takut → Ungu (#EDD5FF)

### 5. **Theme** (`lib/theme/app_theme.dart`)

Mendefinisikan 2 theme (light & dark) dengan estetika minimalis:

**Light Theme:**
- Background: #FAFAFA (putih pastel)
- Primary: #B8A89E (cokelat terang)
- Text: #2C3E50 (biru gelap)

**Dark Theme:**
- Background: #1A1A1A (hitam gelap)
- Primary: #9B8B7E (cokelat)
- Text: #ECEFF1 (putih)

---

## ✨ Fitur Detail

### 1. **Focus Mode**

Implementasi di `EditNotePage`:

```dart
bool _isFocusMode = false;

// Toggle focus mode
IconButton(
  icon: Icon(_isFocusMode ? Icons.fullscreen_exit : Icons.fullscreen),
  onPressed: () {
    setState(() => _isFocusMode = !_isFocusMode);
  },
),

// AppBar hilang ketika focus mode aktif
appBar: _isFocusMode ? null : AppBar(...),
```

**Behavior:**
- AppBar menghilang
- Floating action button hilang
- Keyboard fokus di TextField
- Hanya teks yang terlihat di layar

### 2. **Auto-Save**

Implementasi di `EditNotePage`:

```dart
void _onContentChanged() {
  if (!_isModified) {
    setState(() => _isModified = true);
  }
  // Auto-save setelah 2 detik tidak ada perubahan
  Future.delayed(const Duration(seconds: 2), () {
    if (_isModified && mounted) {
      _autoSave();
    }
  });
}
```

**Fitur:**
- Deteksi perubahan teks
- Wait 2 detik
- Save otomatis
- User tidak perlu save manual

### 3. **Mood-Based Background**

Background berubah saat mengetik:

```dart
// Di EditNotePage
final backgroundColor = isDarkMode
    ? const Color(0xFF2A2A2A)
    : MoodDetector.getColorFromText(_contentController.text);

// Scaffold background berubah sesuai mood
Scaffold(
  backgroundColor: backgroundColor,
  // ...
)
```

**Contoh:**
- Ketik "senang" → Background kuning
- Ketik "sedih" → Background biru
- Auto-update saat mengetik

### 4. **Search Functionality**

Di `HomePage`:

```dart
TextField(
  controller: _searchController,
  onChanged: (value) {
    if (value.isNotEmpty) {
      context.read<NotesProvider>().searchNotes(value);
    } else {
      context.read<NotesProvider>().resetSearch();
    }
  },
)

// Display search results
List<Note> displayNotes = notesProvider.isSearching
    ? notesProvider.searchResults
    : notesProvider.notes;
```

**Query Search:**
```dart
Future<List<Note>> searchNotes(String keyword) async {
  final db = await database;
  final maps = await db.query(
    _tableName,
    where: 'isTrash = ? AND isArchived = ? 
             AND (title LIKE ? OR content LIKE ?)',
    whereArgs: [0, 0, '%$keyword%', '%$keyword%'],
    orderBy: 'updatedAt DESC',
  );
}
```

### 5. **Archive Feature**

```dart
// Archive note
Future<int> archiveNote(int id, bool isArchived) async {
  return await db.update(
    _tableName,
    {'isArchived': isArchived ? 1 : 0},
    where: 'id = ?',
    whereArgs: [id],
  );
}

// Load archived notes
Future<List<Note>> getArchivedNotes() async {
  return await db.query(
    _tableName,
    where: 'isTrash = ? AND isArchived = ?',
    whereArgs: [0, 1],
    orderBy: 'updatedAt DESC',
  );
}
```

### 6. **Trash & Delete**

```dart
// Soft delete (move to trash)
Future<int> moveToTrash(int id, bool isTrash) async {
  return await db.update(
    _tableName,
    {'isTrash': isTrash ? 1 : 0},
    where: 'id = ?',
    whereArgs: [id],
  );
}

// Hard delete (permanent)
Future<int> deleteNote(int id) async {
  return await db.delete(
    _tableName,
    where: 'id = ?',
    whereArgs: [id],
  );
}

// Empty trash
Future<int> emptyTrash() async {
  return await db.delete(_tableName, where: 'isTrash = ?', whereArgs: [1]);
}
```

---

## 📊 Database Schema

### Table: notes

| Column | Type | Constraint | Keterangan |
|--------|------|-----------|-----------|
| id | INTEGER | PRIMARY KEY | Auto increment |
| title | TEXT | NOT NULL | Judul catatan |
| content | TEXT | NOT NULL | Konten catatan |
| createdAt | TEXT | NOT NULL | ISO8601 format |
| updatedAt | TEXT | NOT NULL | ISO8601 format |
| isArchived | INTEGER | DEFAULT 0 | 1 = archived |
| isTrash | INTEGER | DEFAULT 0 | 1 = trash |
| moodKeyword | TEXT | DEFAULT '' | Mood terdeteksi |

### Queries Umum

**Get all active notes:**
```sql
SELECT * FROM notes 
WHERE isTrash = 0 AND isArchived = 0 
ORDER BY updatedAt DESC
```

**Search notes:**
```sql
SELECT * FROM notes 
WHERE isTrash = 0 AND isArchived = 0 
AND (title LIKE '%keyword%' OR content LIKE '%keyword%')
ORDER BY updatedAt DESC
```

**Get archived notes:**
```sql
SELECT * FROM notes 
WHERE isTrash = 0 AND isArchived = 1 
ORDER BY updatedAt DESC
```

**Get trash:**
```sql
SELECT * FROM notes 
WHERE isTrash = 1 
ORDER BY updatedAt DESC
```

---

## 🔄 State Management Flow

### Create Note Flow

```
1. User tekan FAB (+)
2. Navigate ke EditNotePage
3. User input title & content
4. Auto-save setiap 2 detik
   ↓
   DatabaseHelper.insertNote()
   ↓
   NotesProvider.addNote()
   ↓
   notifyListeners() → UI rebuild
5. User tekan "Simpan"
6. Navigate kembali ke HomePage
7. HomePage rebuild dengan note baru
```

### Update Note Flow

```
1. User tap note di HomePage
2. Navigate ke EditNotePage dengan note data
3. User edit text
4. Auto-save setiap 2 detik
   ↓
   DatabaseHelper.updateNote()
   ↓
   NotesProvider.updateNote()
   ↓
   notifyListeners() → UI rebuild
5. User tekan "Simpan" atau back
6. HomePage rebuild dengan note terbaru
```

### Search Flow

```
1. User ketik di search bar
2. TextFieldOnChanged triggered
3. NotesProvider.searchNotes(keyword)
4. DatabaseHelper.searchNotes(keyword)
   ↓
   Query: title LIKE '%keyword%' OR content LIKE '%keyword%'
5. notifyListeners() → UI rebuild
6. DisplayNotes = searchResults
```

### Archive Flow

```
1. User tap note → EditNotePage
2. User tekan menu → Archive
3. NotesProvider.archiveNote(id, true)
4. DatabaseHelper.archiveNote(id, true)
   ↓
   UPDATE notes SET isArchived = 1 WHERE id = ?
5. notifyListeners()
6. Note pindah dari notes[] ke archivedNotes[]
```

---

## 🎨 Customization

### Menambah Mood Baru

Di `lib/utils/mood_detector.dart`:

```dart
static const Map<String, List<String>> moodKeywords = {
  // ... existing moods
  'optimis': ['optimis', 'percaya diri', 'yakin', 'mantap'],
};

static const Map<String, Color> moodColors = {
  // ... existing colors
  'optimis': Color(0xFFE8F5FF), // Light cyan
};
```

### Mengganti Font

Di `lib/theme/app_theme.dart`:

```dart
// Ganti dari Quicksand ke font lain
textTheme: GoogleFonts.poppinsTextTheme( // Dari quicksandTextTheme
  const TextTheme(
    // ... styles
  ),
),
```

### Mengganti Warna Tema

Di `lib/theme/app_theme.dart`:

```dart
colorScheme: const ColorScheme.light(
  primary: Color(0xFF...), // Ganti warna primary
  secondary: Color(0xFF...),
  // ...
),
```

### Menambah Fitur Baru

**Contoh: Menambah fitur Favorites**

1. Add field ke Note model:
```dart
final bool isFavorite;
```

2. Update database:
```dart
// Di DatabaseHelper._onCreate
'isFavorite INTEGER DEFAULT 0,'
```

3. Add method di DatabaseHelper:
```dart
Future<int> toggleFavorite(int id, bool isFav) async {
  return await db.update(
    _tableName,
    {'isFavorite': isFav ? 1 : 0},
    where: 'id = ?',
    whereArgs: [id],
  );
}
```

4. Add provider method:
```dart
Future<void> toggleFavorite(int id) async {
  final note = _notes.firstWhere((n) => n.id == id);
  await _databaseHelper.toggleFavorite(id, !note.isFavorite);
  // Update UI
}
```

---

## 🚀 Performance Tips

1. **Lazy Load Images**: Jika menambah foto
2. **Pagination**: Untuk banyak catatan (>1000)
3. **Indexed Database**: Untuk search cepat
4. **Debounce Search**: Cegah query terlalu sering

---

## 🐛 Debugging

### Enable debug logs

```dart
// Di main.dart
void main() {
  debugPrint('App started');
  // ...
}
```

### Database inspection

```bash
# Install sqlite3 command line
# Navigate ke app storage
adb pull /data/data/com.example.zen_note/databases/zennote.db
# Inspect dengan sqlite3
sqlite3 zennote.db "SELECT * FROM notes;"
```

### Provider state inspection

```dart
// Di Provider context
context.read<NotesProvider>().notes.forEach((note) {
  debugPrint('Note: ${note.title}');
});
```

---

**Dokumentasi ini adalah panduan lengkap untuk memahami dan mengembangkan ZenNote lebih lanjut.**
