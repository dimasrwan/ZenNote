import 'package:flutter/material.dart';

/// Class untuk mendeteksi mood berdasarkan kata kunci dan mengembalikan warna
class MoodDetector {
  /// Daftar mood dan kata kunci yang terkait
  static const Map<String, List<String>> moodKeywords = {
    'senang': [
      'senang',
      'bahagia',
      'gembira',
      'ceria',
      'senyum',
      'haha',
      'hehe',
      'wah',
      'mantap',
      'keren',
      'seru',
      'fun'
    ],
    'sedih': [
      'sedih',
      'duka',
      'muram',
      'menangis',
      'hiks',
      'terpuruk',
      'kecewa',
      'gagal',
      'rugi',
      'sakit'
    ],
    'marah': [
      'marah',
      'kesal',
      'jengkel',
      'gemas',
      'benci',
      'dendam',
      'ngamuk',
      'kesel',
      'sialan'
    ],
    'santai': [
      'santai',
      'relaks',
      'tenang',
      'nyaman',
      'chill',
      'rileks',
      'damai',
      'pergi',
      'jalan'
    ],
    'takut': [
      'takut',
      'khawatir',
      'cemas',
      'panik',
      'gelisah',
      'deg-deg',
      'tegang',
      'grogi'
    ],
  };

  /// Warna pastel untuk setiap mood
  static const Map<String, Color> moodColors = {
    'senang': Color(0xFFFFF9E6), // Kuning pastel
    'sedih': Color(0xFFE0F2FF), // Biru muda pastel
    'marah': Color(0xFFFFE0E6), // Merah muda pastel
    'santai': Color(0xFFE6F9E6), // Hijau pastel
    'takut': Color(0xFFEDD5FF), // Ungu pastel
    'default': Color(0xFFFAFAFA), // Putih pastel
  };

  /// Mendeteksi mood dari text
  static String detectMood(String text) {
    if (text.isEmpty) return 'default';

    final lowerText = text.toLowerCase();

    for (final entry in moodKeywords.entries) {
      for (final keyword in entry.value) {
        if (lowerText.contains(keyword)) {
          return entry.key;
        }
      }
    }

    return 'default';
  }

  /// Mengambil warna berdasarkan mood
  static Color getMoodColor(String mood) {
    return moodColors[mood] ?? moodColors['default']!;
  }

  /// Mengambil warna berdasarkan text
  static Color getColorFromText(String text) {
    final mood = detectMood(text);
    return getMoodColor(mood);
  }

  /// Mendapatkan warna text untuk dark mode
  static Color getTextColorForDarkMode(String mood) {
    // Di dark mode, gunakan warna yang lebih gelap
    const darkTextColors = {
      'senang': Color(0xFF8B6914), // Emas gelap
      'sedih': Color(0xFF4A7BA7), // Biru gelap
      'marah': Color(0xFF8B4D5B), // Merah gelap
      'santai': Color(0xFF4A7D4A), // Hijau gelap
      'takut': Color(0xFF6B4D8B), // Ungu gelap
      'default': Color(0xFF757575), // Abu-abu
    };
    return darkTextColors[mood] ?? darkTextColors['default']!;
  }
}
