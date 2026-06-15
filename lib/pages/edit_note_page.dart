import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';
import '../models/note.dart';
import '../providers/notes_provider.dart';
import '../utils/mood_detector.dart';

/// Halaman untuk membuat dan mengedit catatan
class EditNotePage extends StatefulWidget {
  final Note? note;

  const EditNotePage({super.key, this.note});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  bool _isFocusMode = false;
  bool _isModified = false;
  DateTime _createdAt = DateTime.now();
  bool _isSaving = false;
  Timer? _autoSaveTimer;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _contentController = TextEditingController(text: widget.note?.content ?? '');
    if (widget.note != null) {
      _createdAt = widget.note!.createdAt;
    }

    // Auto-save functionality
    _titleController.addListener(_onContentChanged);
    _contentController.addListener(_onContentChanged);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _autoSaveTimer?.cancel();
    super.dispose();
  }

  /// Callback ketika content berubah
  void _onContentChanged() {
    if (!_isModified) {
      setState(() => _isModified = true);
    }
    // Batalkan timer sebelumnya
    _autoSaveTimer?.cancel();
    
    // Auto-save setelah 2 detik tidak ada perubahan
    _autoSaveTimer = Timer(const Duration(seconds: 2), () {
      if (_isModified && mounted) {
        _autoSave();
      }
    });
  }

  /// Menyimpan catatan secara otomatis
  Future<void> _autoSave() async {
    if (!_isModified || _titleController.text.isEmpty && _contentController.text.isEmpty) {
      return;
    }

    final mood = MoodDetector.detectMood(_contentController.text);
    final note = Note(
      id: widget.note?.id,
      title: _titleController.text,
      content: _contentController.text,
      createdAt: _createdAt,
      updatedAt: DateTime.now(),
      isArchived: widget.note?.isArchived ?? false,
      isTrash: widget.note?.isTrash ?? false,
      moodKeyword: mood,
    );

    if (widget.note == null) {
      // Create new note
      await context.read<NotesProvider>().addNote(note);
    } else {
      // Update existing note
      await context.read<NotesProvider>().updateNote(note);
    }

    if (mounted) {
      setState(() => _isModified = false);
    }
  }

  /// Menyimpan catatan secara manual
  Future<void> _saveNote() async {
    if (_titleController.text.isEmpty && _contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Catatan tidak boleh kosong')),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final mood = MoodDetector.detectMood(_contentController.text);
      final note = Note(
        id: widget.note?.id,
        title: _titleController.text,
        content: _contentController.text,
        createdAt: _createdAt,
        updatedAt: DateTime.now(),
        isArchived: widget.note?.isArchived ?? false,
        isTrash: widget.note?.isTrash ?? false,
        moodKeyword: mood,
      );

      if (widget.note == null) {
        // Create new note
        await context.read<NotesProvider>().addNote(note);
      } else {
        // Update existing note
        await context.read<NotesProvider>().updateNote(note);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Catatan berhasil disimpan')),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final currentMood = MoodDetector.detectMood(_contentController.text);
    final textColor = MoodDetector.getTextColorForDarkMode(currentMood);
    final backgroundColor = isDarkMode
        ? const Color(0xFF1A1A1A)
        : MoodDetector.getColorFromText(_contentController.text);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) return;
        
        if (_isModified) {
          final shouldPop = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Simpan perubahan?'),
              content: const Text('Anda memiliki perubahan yang belum disimpan.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Jangan Simpan'),
                ),
                TextButton(
                  onPressed: () {
                    _saveNote();
                    Navigator.pop(context, true);
                  },
                  child: const Text('Simpan'),
                ),
              ],
            ),
          ) ?? false;
          
          if (shouldPop && context.mounted) {
            Navigator.pop(context, false);
          }
        } else {
          if (context.mounted) {
            Navigator.pop(context, false);
          }
        }
      },
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: _isFocusMode
            ? null
            : AppBar(
                backgroundColor: backgroundColor,
                elevation: 0,
                title: const Text('Catatan'),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    if (_isModified) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Simpan perubahan?'),
                          content: const Text(
                              'Anda memiliki perubahan yang belum disimpan.'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context, false);
                              },
                              child: const Text('Jangan Simpan'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                _saveNote();
                              },
                              child: const Text('Simpan'),
                            ),
                          ],
                        ),
                      );
                    } else {
                      Navigator.pop(context, false);
                    }
                  },
                ),
                actions: [
                  IconButton(
                    icon: Icon(
                      _isFocusMode
                          ? Icons.fullscreen_exit
                          : Icons.fullscreen,
                    ),
                    onPressed: () {
                      setState(() => _isFocusMode = !_isFocusMode);
                    },
                  ),
                  if (widget.note != null)
                    PopupMenuButton(
                      onSelected: (value) {
                        if (value == 'archive') {
                          context.read<NotesProvider>().archiveNote(
                                widget.note!.id!,
                                !widget.note!.isArchived,
                              );
                          Navigator.pop(context, true);
                        } else if (value == 'delete') {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Hapus catatan?'),
                              content: const Text(
                                  'Catatan akan dipindahkan ke trash.'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Batal'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    context
                                        .read<NotesProvider>()
                                        .deleteNote(widget.note!.id!);
                                    Navigator.pop(context);
                                    Navigator.pop(context, true);
                                  },
                                  child: const Text('Hapus'),
                                ),
                              ],
                            ),
                          );
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'archive',
                          child: Row(
                            children: [
                              Icon(
                                widget.note!.isArchived
                                    ? Icons.unarchive
                                    : Icons.archive,
                              ),
                              const SizedBox(width: 8),
                              Text(widget.note!.isArchived
                                  ? 'Keluarkan dari Arsip'
                                  : 'Arsipkan'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete),
                              SizedBox(width: 8),
                              Text('Hapus'),
                            ],
                          ),
                        ),
                      ],
                    ),
                ],
              ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title input
                TextField(
                  controller: _titleController,
                  style: GoogleFonts.quicksand(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode
                        ? const Color(0xFFECEFF1)
                        : textColor,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Judul catatan...',
                    hintStyle: GoogleFonts.quicksand(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode
                          ? const Color(0xFF757575)
                          : textColor.withValues(alpha: 0.5),
                    ),
                    border: InputBorder.none,
                    filled: false,
                  ),
                ),
                const SizedBox(height: 8),

                // Content input
                TextField(
                  controller: _contentController,
                  maxLines: null,
                  style: GoogleFonts.quicksand(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode
                        ? const Color(0xFFB0BEC5)
                        : const Color(0xFF34495E),
                    height: 1.6,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Mulai mengetik...',
                    hintStyle: GoogleFonts.quicksand(
                      fontSize: 16,
                      color: isDarkMode
                          ? const Color(0xFF757575)
                          : const Color(0xFFBDBDBD),
                    ),
                    border: InputBorder.none,
                    filled: false,
                  ),
                ),
                const SizedBox(height: 24),

                // Save button
                if (!_isFocusMode)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isSaving ? null : _saveNote,
                      child: _isSaving
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Text('Simpan'),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
