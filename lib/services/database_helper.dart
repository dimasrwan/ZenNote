import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/note.dart';

/// Helper class untuk mengelola database Sqflite
class DatabaseHelper {
  static const String _databaseName = 'zennote.db';
  static const int _databaseVersion = 1;
  static const String _tableName = 'notes';

  static final DatabaseHelper _instance = DatabaseHelper._internal();

  Database? _database;

  DatabaseHelper._internal();

  factory DatabaseHelper() {
    return _instance;
  }

  /// Mendapatkan database instance
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// Inisialisasi database
  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  /// Membuat tabel saat pertama kali
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableName (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        isArchived INTEGER DEFAULT 0,
        isTrash INTEGER DEFAULT 0,
        moodKeyword TEXT DEFAULT ''
      )
    ''');
  }

  /// CREATE: Menambah catatan baru
  Future<int> insertNote(Note note) async {
    final db = await database;
    return await db.insert(_tableName, note.toMap());
  }

  /// READ: Mengambil semua catatan (tidak di trash & tidak di archive)
  Future<List<Note>> getAllNotes() async {
    final db = await database;
    final maps = await db.query(
      _tableName,
      where: 'isTrash = ? AND isArchived = ?',
      whereArgs: [0, 0],
      orderBy: 'updatedAt DESC',
    );
    return List.generate(maps.length, (i) => Note.fromMap(maps[i]));
  }

  /// READ: Mengambil catatan yang diarsipkan
  Future<List<Note>> getArchivedNotes() async {
    final db = await database;
    final maps = await db.query(
      _tableName,
      where: 'isTrash = ? AND isArchived = ?',
      whereArgs: [0, 1],
      orderBy: 'updatedAt DESC',
    );
    return List.generate(maps.length, (i) => Note.fromMap(maps[i]));
  }

  /// READ: Mengambil catatan di trash
  Future<List<Note>> getTrashNotes() async {
    final db = await database;
    final maps = await db.query(
      _tableName,
      where: 'isTrash = ?',
      whereArgs: [1],
      orderBy: 'updatedAt DESC',
    );
    return List.generate(maps.length, (i) => Note.fromMap(maps[i]));
  }

  /// READ: Mengambil catatan berdasarkan ID
  Future<Note?> getNoteById(int id) async {
    final db = await database;
    final maps = await db.query(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Note.fromMap(maps.first);
    }
    return null;
  }

  /// READ: Mencari catatan berdasarkan keyword
  Future<List<Note>> searchNotes(String keyword) async {
    final db = await database;
    final maps = await db.query(
      _tableName,
      where:
          'isTrash = ? AND isArchived = ? AND (title LIKE ? OR content LIKE ?)',
      whereArgs: [0, 0, '%$keyword%', '%$keyword%'],
      orderBy: 'updatedAt DESC',
    );
    return List.generate(maps.length, (i) => Note.fromMap(maps[i]));
  }

  /// UPDATE: Memperbarui catatan
  Future<int> updateNote(Note note) async {
    final db = await database;
    return await db.update(
      _tableName,
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  /// UPDATE: Memindahkan catatan ke archive
  Future<int> archiveNote(int id, bool isArchived) async {
    final db = await database;
    return await db.update(
      _tableName,
      {'isArchived': isArchived ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// UPDATE: Memindahkan catatan ke trash
  Future<int> moveToTrash(int id, bool isTrash) async {
    final db = await database;
    return await db.update(
      _tableName,
      {'isTrash': isTrash ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// DELETE: Menghapus catatan secara permanen
  Future<int> deleteNote(int id) async {
    final db = await database;
    return await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// DELETE: Mengosongkan trash (hapus semua catatan di trash)
  Future<int> emptyTrash() async {
    final db = await database;
    return await db.delete(_tableName, where: 'isTrash = ?', whereArgs: [1]);
  }

  /// Helper: Menghitung jumlah catatan
  Future<int> countNotes() async {
    final db = await database;
    final result =
        await db.rawQuery('SELECT COUNT(*) as count FROM $_tableName');
    return Sqflite.firstIntValue(result) ?? 0;
  }
}
