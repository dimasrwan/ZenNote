import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/database_helper.dart';

/// Provider untuk mengelola state catatan menggunakan Provider package
class NotesProvider extends ChangeNotifier {
  List<Note> _notes = [];
  List<Note> _archivedNotes = [];
  List<Note> _trashNotes = [];
  List<Note> _searchResults = [];
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  bool _isSearching = false;

  // Getters
  List<Note> get notes => _notes;
  List<Note> get archivedNotes => _archivedNotes;
  List<Note> get trashNotes => _trashNotes;
  List<Note> get searchResults => _searchResults;
  bool get isSearching => _isSearching;

  /// Inisialisasi dan load semua catatan
  Future<void> loadNotes() async {
    _notes = await _databaseHelper.getAllNotes();
    notifyListeners();
  }

  /// Load catatan yang diarsipkan
  Future<void> loadArchivedNotes() async {
    _archivedNotes = await _databaseHelper.getArchivedNotes();
    notifyListeners();
  }

  /// Load catatan di trash
  Future<void> loadTrashNotes() async {
    _trashNotes = await _databaseHelper.getTrashNotes();
    notifyListeners();
  }

  /// Menambah catatan baru
  Future<void> addNote(Note note) async {
    final id = await _databaseHelper.insertNote(note);
    final newNote = note.copyWith(id: id);
    _notes.insert(0, newNote);
    notifyListeners();
  }

  /// Memperbarui catatan
  Future<void> updateNote(Note note) async {
    await _databaseHelper.updateNote(note);
    final index = _notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      _notes[index] = note;
    }
    notifyListeners();
  }

  /// Menghapus catatan (pindah ke trash)
  Future<void> deleteNote(int id) async {
    await _databaseHelper.moveToTrash(id, true);
    _notes.removeWhere((n) => n.id == id);
    await loadTrashNotes();
    notifyListeners();
  }

  /// Mengembalikan catatan dari trash
  Future<void> restoreFromTrash(int id) async {
    await _databaseHelper.moveToTrash(id, false);
    final note = await _databaseHelper.getNoteById(id);
    if (note != null) {
      _notes.insert(0, note);
      _trashNotes.removeWhere((n) => n.id == id);
    }
    notifyListeners();
  }

  /// Menghapus catatan secara permanen
  Future<void> permanentlyDeleteNote(int id) async {
    await _databaseHelper.deleteNote(id);
    _trashNotes.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  /// Mengarsipkan catatan
  Future<void> archiveNote(int id, bool archive) async {
    await _databaseHelper.archiveNote(id, archive);
    if (archive) {
      final note = _notes.firstWhere((n) => n.id == id);
      _notes.removeWhere((n) => n.id == id);
      _archivedNotes.insert(0, note.copyWith(isArchived: true));
    } else {
      final note = _archivedNotes.firstWhere((n) => n.id == id);
      _archivedNotes.removeWhere((n) => n.id == id);
      _notes.insert(0, note.copyWith(isArchived: false));
    }
    notifyListeners();
  }

  /// Mencari catatan berdasarkan keyword
  Future<void> searchNotes(String keyword) async {
    if (keyword.isEmpty) {
      _searchResults = [];
      _isSearching = false;
    } else {
      _searchResults = await _databaseHelper.searchNotes(keyword);
      _isSearching = true;
    }
    notifyListeners();
  }

  /// Reset search
  void resetSearch() {
    _searchResults = [];
    _isSearching = false;
    notifyListeners();
  }

  /// Mengosongkan trash
  Future<void> emptyTrash() async {
    await _databaseHelper.emptyTrash();
    _trashNotes = [];
    notifyListeners();
  }
}
