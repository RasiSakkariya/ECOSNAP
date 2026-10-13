import 'package:flutter/material.dart';

class AppTColors {
  // Colors
  static const Color primaryGreen = Color.fromARGB(255, 7, 58, 41); // Emerald 500
  static const Color darkGreen = Color.fromARGB(255, 8, 48, 36); // Emerald 700
  static const Color lightGreen = Color(0xFFD1FAE5); // Emerald 100
  static const Color backgroundWhite = Color(0xFFF9FAFB); // Gray 50
  static const Color darkText = Color(0xFF1F2937); // Gray 800
  static const Color lightText = Color(0xFF6B7280); // Gray 500
  static const Color errorRed = Color.fromARGB(255, 207, 34, 34); // Red 500

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryGreen, darkGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Text Styles
  static const TextStyle heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: darkText,
    letterSpacing: -0.5,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: darkText,
  );

  static const TextStyle bodyText = TextStyle(
    fontSize: 16,
    color: darkText,
  );

  static const TextStyle subtext = TextStyle(
    fontSize: 14,
    color: lightText,
  );

  // Input Decoration
  static InputDecoration inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: primaryGreen),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryGreen, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  // Button Style
  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: primaryGreen,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(vertical: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    elevation: 4,
    shadowColor: primaryGreen.withOpacity(0.4),
    textStyle: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  );
}
