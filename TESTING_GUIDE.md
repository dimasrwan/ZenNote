# 🧪 Testing Guide & Examples

Panduan untuk testing ZenNote dan contoh-contoh penggunaan.

## 📋 Manual Testing Checklist

### ✅ Home Page Tests

- [ ] **Load Notes**
  - [ ] Aplikasi launch dengan benar
  - [ ] Home page menampilkan list catatan
  - [ ] Catatan ditampilkan dalam urutan terbaru ke terlama (updatedAt DESC)
  - [ ] Empty state muncul saat tidak ada catatan

- [ ] **Note Card Display**
  - [ ] Judul catatan ditampilkan dengan benar
  - [ ] Konten preview (max 3 lines)
  - [ ] Timestamp format: "dd MMM yyyy, HH:mm" (contoh: "27 Apr 2026, 14:30")
  - [ ] Background berubah sesuai mood
  - [ ] Card memiliki shadow dan rounded corners

- [ ] **Search Functionality**
  - [ ] Search bar fokus saat diklik
  - [ ] Tombol clear muncul saat ada text
  - [ ] Search hasil real-time saat mengetik
  - [ ] Clear button menghapus text dan reset hasil
  - [ ] Search case-insensitive (senang = Senang)
  - [ ] Mencari di judul dan konten
  - [ ] Tidak ada hasil menampilkan empty state

- [ ] **Tab Navigation**
  - [ ] Tab Catatan menampilkan notes aktif
  - [ ] Tab Arsip menampilkan archived notes
  - [ ] Tab Trash menampilkan deleted notes
  - [ ] Switch tab seamless
  - [ ] Selected tab highlighted dengan warna primary

---

### ✅ Create Note Tests

- [ ] **New Note Creation**
  - [ ] FAB (+) button accessible dan clickable
  - [ ] Navigate ke EditNotePage
  - [ ] Judul field kosong untuk new note
  - [ ] Content field kosong untuk new note
  - [ ] Keyboard muncul otomatis di content field

- [ ] **Auto-Save**
  - [ ] Ketik di title → tidak langsung save
  - [ ] Tunggu 2 detik → auto-save trigger
  - [ ] Check database → note tersimpan
  - [ ] Reload app → note masih ada
  - [ ] Edit kembali → update terakhir berubah

- [ ] **Save Button**
  - [ ] "Simpan" button disabled saat loading
  - [ ] Loading indicator muncul saat save
  - [ ] Success snackbar muncul
  - [ ] Navigate kembali ke home setelah save
  - [ ] Catatan baru muncul di home list

---

### ✅ Edit Note Tests

- [ ] **Open Existing Note**
  - [ ] Tap note di home → buka EditNotePage
  - [ ] Judul ter-populate dengan benar
  - [ ] Konten ter-populate dengan benar
  - [ ] CreatedAt tidak berubah saat edit
  - [ ] UpdatedAt berubah ke waktu sekarang

- [ ] **Modify Content**
  - [ ] Edit judul → auto-save
  - [ ] Edit konten → auto-save
  - [ ] Delete text → auto-save
  - [ ] Paste text → auto-save
  - [ ] Database update sesuai perubahan

- [ ] **Menu Options**
  - [ ] Menu button (3 dots) visible
  - [ ] Archive option available
  - [ ] Delete option available
  - [ ] Archive note → pindah ke Archive tab
  - [ ] Delete note → pindah ke Trash tab

---

### ✅ Focus Mode Tests

- [ ] **Toggle Focus Mode**
  - [ ] Fullscreen icon visible di AppBar
  - [ ] Click icon → AppBar hilang
  - [ ] Click icon lagi → AppBar muncul
  - [ ] Floating button hilang saat focus mode
  - [ ] Keyboard tetap fokus di text field
  - [ ] Hanya content field yang visible

- [ ] **Exit Focus Mode**
  - [ ] Press back → show dialog saat ada unsaved
  - [ ] Click icon → exit focus mode
  - [ ] AppBar muncul kembali

---

### ✅ Mood Detection Tests

- [ ] **Mood Colors**
  - [ ] Type "senang" → background kuning (#FFF9E6)
  - [ ] Type "sedih" → background biru (#E0F2FF)
  - [ ] Type "marah" → background merah muda (#FFE0E6)
  - [ ] Type "santai" → background hijau (#E6F9E6)
  - [ ] Type "takut" → background ungu (#EDD5FF)
  - [ ] Type random text → background default (#FAFAFA)

- [ ] **Live Update**
  - [ ] Delete word → color reset ke default
  - [ ] Add word → color berubah sesuai mood baru
  - [ ] Clear all → color kembali default
  - [ ] Multiple keywords → priority first keyword found

---

### ✅ Archive Tests

- [ ] **Archive Note**
  - [ ] Open note → menu → Archive
  - [ ] Note hilang dari Home tab
  - [ ] Note muncul di Archive tab
  - [ ] isArchived = 1 di database

- [ ] **Unarchive Note**
  - [ ] Open note di Archive → menu → Keluarkan dari Arsip
  - [ ] Note hilang dari Archive tab
  - [ ] Note muncul di Home tab
  - [ ] isArchived = 0 di database

- [ ] **Archive Page**
  - [ ] Click Archive tab → show archived notes
  - [ ] Archived notes bisa di-tap
  - [ ] Bisa di-unarchive dari halaman ini
  - [ ] Empty state saat tidak ada archived

---

### ✅ Trash Tests

- [ ] **Delete to Trash**
  - [ ] Open note → menu → Hapus
  - [ ] Confirm dialog muncul
  - [ ] Click Hapus → note pindah ke Trash
  - [ ] Note hilang dari Home
  - [ ] isTrash = 1 di database

- [ ] **Restore from Trash**
  - [ ] Open Trash tab → tap menu
  - [ ] Click Pulihkan → note kembali ke Home
  - [ ] Note hilang dari Trash
  - [ ] isTrash = 0 di database

- [ ] **Permanent Delete**
  - [ ] Open Trash → tap menu
  - [ ] Click Hapus Permanen
  - [ ] Confirm dialog muncul
  - [ ] Click Hapus → note dihapus permanen
  - [ ] Note hilang dari database

- [ ] **Empty Trash**
  - [ ] Go to Trash tab (ada notes)
  - [ ] Click ikon delete_sweep
  - [ ] Confirm dialog
  - [ ] All trash notes dihapus sekaligus
  - [ ] Trash tab kosong

- [ ] **Trash Page**
  - [ ] Click Trash tab → show deleted notes
  - [ ] Each note punya restore & delete permanent options
  - [ ] Empty state saat trash kosong

---

### ✅ Search Tests

- [ ] **Search by Title**
  - [ ] Create note: title "Meeting dengan Tim"
  - [ ] Search "Meeting" → note muncul
  - [ ] Search "Tim" → note muncul
  - [ ] Search "Tidak Ada" → empty state

- [ ] **Search by Content**
  - [ ] Create note: content "Diskusi tentang Flutter"
  - [ ] Search "Diskusi" → note muncul
  - [ ] Search "Flutter" → note muncul
  - [ ] Search "tidak ada" → empty state

- [ ] **Case Insensitive**
  - [ ] Create note with "SENANG"
  - [ ] Search "senang" → note muncul
  - [ ] Search "Senang" → note muncul
  - [ ] Search "SENANG" → note muncul

- [ ] **Clear Search**
  - [ ] Search something
  - [ ] Click clear button
  - [ ] Search results cleared
  - [ ] Back to home list

- [ ] **Exclude Trash & Archived**
  - [ ] Archive note "Catatan Arsip"
  - [ ] Search "Catatan Arsip" → tidak muncul di home search
  - [ ] Go to Archive → muncul dengan search
  - [ ] Delete note → pindah ke Trash
  - [ ] Search → tidak muncul di home search

---

### ✅ Dark Mode Tests

- [ ] **Toggle Dark Mode**
  - [ ] Click settings (⚙️) → SettingsPage
  - [ ] Toggle "Mode Gelap" ON
  - [ ] Theme instant berubah ke dark
  - [ ] All text colors adjust
  - [ ] Toggle OFF → back to light mode

- [ ] **Persistence**
  - [ ] Set dark mode ON
  - [ ] Close app completely
  - [ ] Reopen app → dark mode masih ON
  - [ ] Set dark mode OFF
  - [ ] Close app → reopen
  - [ ] Light mode masih ON

- [ ] **Dark Mode Colors**
  - [ ] Background: #1A1A1A (hitam)
  - [ ] Primary: #9B8B7E (cokelat)
  - [ ] Text: #ECEFF1 (putih)
  - [ ] AppBar background: #1A1A1A
  - [ ] Cards: #2A2A2A

- [ ] **Mood Colors in Dark Mode**
  - [ ] Dark mode ON
  - [ ] Create note dengan mood keywords
  - [ ] Cards background: #2A2A2A (consistent)
  - [ ] Text color adjust untuk visibility

---

### ✅ Settings Page Tests

- [ ] **Settings Page Load**
  - [ ] Click ⚙️ icon di home
  - [ ] SettingsPage opened
  - [ ] "Tampilan" section visible
  - [ ] "Tentang" section visible

- [ ] **Dark Mode Switch**
  - [ ] Toggle visible dan functional
  - [ ] Current state matches actual theme
  - [ ] Toggle changes theme instantly

- [ ] **About Section**
  - [ ] App name "ZenNote" displayed
  - [ ] Description shown
  - [ ] Version "1.0.0" shown

---

### ✅ Database Tests

- [ ] **Create**
  - [ ] New note → insert DB
  - [ ] Check zennote.db → note tersimpan
  - [ ] ID auto-increment

- [ ] **Read**
  - [ ] Load home → query getAllNotes
  - [ ] Load archive → query getArchivedNotes
  - [ ] Load trash → query getTrashNotes
  - [ ] Search → query searchNotes

- [ ] **Update**
  - [ ] Edit note → updateNote query
  - [ ] Archive note → archiveNote query
  - [ ] Move to trash → moveToTrash query

- [ ] **Delete**
  - [ ] Permanent delete → deleteNote
  - [ ] Empty trash → emptyTrash (batch delete)

---

### ✅ UI/UX Tests

- [ ] **Responsiveness**
  - [ ] Portrait mode → proper layout
  - [ ] Landscape mode → proper layout
  - [ ] Rotate device → maintain state
  - [ ] Text readable di semua ukuran

- [ ] **Performance**
  - [ ] Load 100+ notes → smooth scrolling
  - [ ] Search 100+ notes → responsive
  - [ ] No jank atau lag
  - [ ] Auto-save tidak block UI

- [ ] **Typography**
  - [ ] Font Quicksand loaded correctly
  - [ ] Title: 24sp, weight 600
  - [ ] Body: 16sp, weight 400
  - [ ] Small: 12sp, weight 400
  - [ ] All text readable

- [ ] **Spacing & Layout**
  - [ ] Padding consistent (16px default)
  - [ ] Border radius: 12px (cards), 16px (FAB)
  - [ ] Alignment proper
  - [ ] No overflow text

---

## 🧑‍💻 Code Testing Examples

### Test Create Note

```dart
test('Create new note', () async {
  // Setup
  final note = Note(
    title: 'Test Note',
    content: 'Test Content',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  // Execute
  final id = await dbHelper.insertNote(note);

  // Verify
  expect(id, isNotNull);
  expect(id, greaterThan(0));

  // Check database
  final savedNote = await dbHelper.getNoteById(id);
  expect(savedNote?.title, 'Test Note');
  expect(savedNote?.content, 'Test Content');
});
```

### Test Search

```dart
test('Search notes', () async {
  // Setup
  await dbHelper.insertNote(Note(
    title: 'Meeting Notes',
    content: 'Diskusi Flutter',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  ));

  // Execute
  final results = await dbHelper.searchNotes('Flutter');

  // Verify
  expect(results.length, 1);
  expect(results.first.content, 'Diskusi Flutter');
});
```

### Test Mood Detection

```dart
test('Detect mood from text', () {
  expect(MoodDetector.detectMood('senang sekali'), 'senang');
  expect(MoodDetector.detectMood('sedih banget'), 'sedih');
  expect(MoodDetector.detectMood('marah'), 'marah');
  expect(MoodDetector.detectMood('santai aja'), 'santai');
  expect(MoodDetector.detectMood('random text'), 'default');
});
```

### Test Mood Color

```dart
test('Get mood color', () {
  final color = MoodDetector.getColorFromText('senang');
  expect(color, Color(0xFFFFF9E6)); // Yellow

  final color2 = MoodDetector.getColorFromText('sedih');
  expect(color2, Color(0xFFE0F2FF)); // Blue
});
```

---

## 🔍 Integration Tests

### Test Complete Flow

```dart
void main() {
  group('Create and Archive Note', () {
    testWidgets('Complete workflow', (WidgetTester tester) async {
      // Build app
      await tester.pumpWidget(const ZenNoteApp());

      // Create note
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      // Enter title
      await tester.enterText(
        find.byType(TextField).first,
        'Test Note',
      );

      // Enter content
      await tester.enterText(
        find.byType(TextField).last,
        'Test Content',
      );

      // Save
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      // Verify note appears in list
      expect(find.text('Test Note'), findsOneWidget);

      // Archive note
      await tester.tap(find.text('Test Note'));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Arsipkan'));
      await tester.pumpAndSettle();

      // Verify note moved to archive
      expect(find.text('Test Note'), findsNothing); // Not in home
      await tester.tap(find.text('Arsip'));
      await tester.pumpAndSettle();
      expect(find.text('Test Note'), findsOneWidget); // In archive
    });
  });
}
```

---

## 🐛 Common Issues & Solutions

### Issue: Notes not saving

**Steps to debug:**
1. Check database creation: `adb shell sqlite3 /data/data/.../zennote.db ".tables"`
2. Check auto-save delay: Look for 2-second timer in EditNotePage
3. Check NotesProvider.addNote() called
4. Check DatabaseHelper.insertNote() returns valid ID

### Issue: Search not working

**Steps to debug:**
1. Check SearchNotes query in DatabaseHelper
2. Verify LIKE clause: `'%keyword%'`
3. Check NotesProvider.searchNotes() called
4. Check UI displays searchResults

### Issue: Dark mode not persisting

**Steps to debug:**
1. Check ThemeProvider.init() called
2. Check SharedPreferences dependency added
3. Check 'isDarkMode' key in SharedPreferences
4. Check BuildContext.read() in main.dart

### Issue: Archive/Trash not working

**Steps to debug:**
1. Check archiveNote() query: `UPDATE notes SET isArchived = ?`
2. Check moveToTrash() query: `UPDATE notes SET isTrash = ?`
3. Check NotesProvider loads correct list
4. Check UI displays correct tabs

---

## 📝 Test Report Template

```markdown
# Test Report - ZenNote v1.0.0

**Date**: [Tanggal Testing]
**Tester**: [Nama]
**Device**: [Device Info]
**Flutter Version**: [Version]

## Test Results

| Feature | Status | Notes |
|---------|--------|-------|
| Create Note | ✅ PASS | Auto-save works |
| Edit Note | ✅ PASS | Changes persist |
| Delete Note | ✅ PASS | Moves to trash |
| Archive Note | ✅ PASS | Organized properly |
| Search | ✅ PASS | Case-insensitive |
| Dark Mode | ✅ PASS | Theme persists |
| Focus Mode | ✅ PASS | Full screen editing |
| Mood Detection | ✅ PASS | Colors change |

## Issues Found

1. [Issue title] - [Severity] - [Description]

## Recommendations

- [Recommendation 1]
- [Recommendation 2]

**Overall Status**: PASS / FAIL
```

---

**Testing adalah kunci untuk aplikasi yang stabil dan user-friendly!** 🧪

