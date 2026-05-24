/// Model untuk menyimpan data catatan
class Note {
  final int? id;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isArchived;
  final bool isTrash;
  final String moodKeyword; // Untuk menyimpan mood yang terdeteksi

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    this.isArchived = false,
    this.isTrash = false,
    this.moodKeyword = '',
  });

  /// Konversi Note ke Map untuk database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isArchived': isArchived ? 1 : 0,
      'isTrash': isTrash ? 1 : 0,
      'moodKeyword': moodKeyword,
    };
  }

  /// Buat Note dari Map database
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'] ?? '',
      content: map['content'] ?? '',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(map['updatedAt'] ?? DateTime.now().toIso8601String()),
      isArchived: (map['isArchived'] ?? 0) == 1,
      isTrash: (map['isTrash'] ?? 0) == 1,
      moodKeyword: map['moodKeyword'] ?? '',
    );
  }

  /// Copy dengan perubahan beberapa field
  Note copyWith({
    int? id,
    String? title,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isArchived,
    bool? isTrash,
    String? moodKeyword,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isArchived: isArchived ?? this.isArchived,
      isTrash: isTrash ?? this.isTrash,
      moodKeyword: moodKeyword ?? this.moodKeyword,
    );
  }
}
