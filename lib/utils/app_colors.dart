import 'package:flutter/material.dart';

class AppColors {
  // 🌤️ Brand colors
  static const Color primary = Color(0xFF4FACFE); // Sky Blue
  static const Color secondary = Color(0xFF00F2FE); // Cyan
  static const Color accent = Color(0xFFFFC107); // Sun Yellow

  // 🎨 Background & surface
  static const Color background = Color(0xFFF4F6FB);
  static const Color surface = Colors.white;

  // ❌ Error
  static const Color error = Color(0xFFB00020);

  // 📝 Text
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textLight = Colors.white;
  static const Color textMuted = Colors.white70;

  // 🧱 UI elements
  static const Color divider = Color(0xFFE0E0E0);
  static const Color cardShadow = Color(0x1A000000);

  // 🌈 Weather gradients
  static const LinearGradient sunnyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );

  static const LinearGradient rainyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
  );
}
