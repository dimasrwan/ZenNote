import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/note.dart';
import '../providers/notes_provider.dart';
import '../utils/mood_detector.dart';
import 'edit_note_page.dart';
import 'archive_page.dart';
import 'trash_page.dart';
import 'settings_page.dart';

/// Halaman utama yang menampilkan daftar catatan
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    // Load catatan saat halaman pertama kali dibuat
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotesProvider>().loadNotes();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ZenNote'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari catatan...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          context.read<NotesProvider>().resetSearch();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: isDarkMode
                        ? const Color(0xFF3A3A3A)
                        : const Color(0xFFE0E0E0),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: isDarkMode
                        ? const Color(0xFF3A3A3A)
                        : const Color(0xFFE0E0E0),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: isDarkMode
                        ? const Color(0xFF9B8B7E)
                        : const Color(0xFFB8A89E),
                    width: 2,
                  ),
                ),
              ),
              onChanged: (value) {
                setState(() {});
                if (value.isNotEmpty) {
                  context.read<NotesProvider>().searchNotes(value);
                } else {
                  context.read<NotesProvider>().resetSearch();
                }
              },
            ),
          ),

          // Tab navigation
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildTabButton(0, 'Catatan', Icons.note_outlined),
                  _buildTabButton(1, 'Arsip', Icons.archive_outlined),
                  _buildTabButton(2, 'Trash', Icons.delete_outline),
                ],
              ),
            ),
          ),

          // Content
          Expanded(
            child: _buildTabContent(),
          ),
        ],
      ),
      floatingActionButton: _selectedTabIndex == 0
          ? FloatingActionButton(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const EditNotePage(),
                  ),
                );
                if (result == true) {
                  if (mounted) {
                    context.read<NotesProvider>().loadNotes();
                  }
                }
              },
              tooltip: 'Catatan Baru',
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  /// Build tab button
  Widget _buildTabButton(int index, String label, IconData icon) {
    final isSelected = _selectedTabIndex == index;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FilterChip(
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedTabIndex = index;
            _searchController.clear();
            context.read<NotesProvider>().resetSearch();
          });
        },
        avatar: Icon(icon, size: 18),
        label: Text(label),
        backgroundColor: isDarkMode
            ? const Color(0xFF2A2A2A)
            : const Color(0xFFF5F5F5),
        selectedColor: isDarkMode
            ? const Color(0xFF9B8B7E)
            : const Color(0xFFB8A89E),
        labelStyle: TextStyle(
          color: isSelected
              ? (isDarkMode ? Colors.black : Colors.white)
              : (isDarkMode ? const Color(0xFFECEFF1) : const Color(0xFF2C3E50)),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  /// Build content berdasarkan tab yang dipilih
  Widget _buildTabContent() {
    return Consumer<NotesProvider>(
      builder: (context, notesProvider, child) {
        List<Note> displayNotes;

        if (_selectedTabIndex == 0) {
          displayNotes = notesProvider.isSearching
              ? notesProvider.searchResults
              : notesProvider.notes;
        } else if (_selectedTabIndex == 1) {
          displayNotes = notesProvider.archivedNotes;
        } else {
          displayNotes = notesProvider.trashNotes;
        }

        if (displayNotes.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _selectedTabIndex == 0
                      ? Icons.note_outlined
                      : _selectedTabIndex == 1
                          ? Icons.archive_outlined
                          : Icons.delete_outline,
                  size: 64,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
                ),
                const SizedBox(height: 16),
                Text(
                  _selectedTabIndex == 0
                      ? 'Tidak ada catatan'
                      : _selectedTabIndex == 1
                          ? 'Tidak ada catatan yang diarsipkan'
                          : 'Trash kosong',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.5),
                      ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: displayNotes.length,
          itemBuilder: (context, index) {
            return _buildNoteCard(context, displayNotes[index]);
          },
        );
      },
    );
  }

  /// Build note card
  Widget _buildNoteCard(BuildContext context, Note note) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDarkMode
        ? const Color(0xFF2A2A2A)
        : MoodDetector.getColorFromText(note.content);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditNotePage(note: note),
                ),
              );
              if (result == true && mounted) {
                context.read<NotesProvider>().loadNotes();
                if (_selectedTabIndex == 1) {
                  context.read<NotesProvider>().loadArchivedNotes();
                } else if (_selectedTabIndex == 2) {
                  context.read<NotesProvider>().loadTrashNotes();
                }
              }
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    note.title.isEmpty ? 'Catatan Tanpa Judul' : note.title,
                    style: GoogleFonts.quicksand(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode
                          ? const Color(0xFFECEFF1)
                          : MoodDetector.getTextColorForDarkMode(
                              MoodDetector.detectMood(note.content)),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),

                  // Content preview
                  Text(
                    note.content.isEmpty ? 'Tidak ada konten' : note.content,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isDarkMode
                              ? const Color(0xFFB0BEC5)
                              : const Color(0xFF666666),
                        ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),

                  // Timestamp
                  Text(
                    DateFormat('dd MMM yyyy, HH:mm').format(note.updatedAt),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isDarkMode
                              ? const Color(0xFF78909C)
                              : const Color(0xFF95A5A6),
                          fontSize: 11,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
