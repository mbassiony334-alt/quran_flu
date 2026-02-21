import 'package:flutter/material.dart';

class AppManager {
  /// ================= COLORS =================

  static const Color primaryGold = Color(0xFFD4AF37);
  static const Color darkBrown = Color(0xFF2E1F18);
  static const Color cardBrown = Color(0xFF3E2C23);
  static const Color creamBackground = Color(0xFFF6EAD8);
  static const Color darkOverlay = Colors.black54;

  /// ================= TEXT STYLES =================

  static const TextStyle surahTitleStyle = TextStyle(
    fontFamily: "Amiri",
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: primaryGold,
  );

  static const TextStyle ayahTextStyle = TextStyle(
    fontFamily: "Amiri",
    fontSize: 22,
    height: 2,
    color: darkBrown,
  );

  static const TextStyle ayahNumberStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: primaryGold,
  );

  /// ================= DECORATIONS =================

  static BoxDecoration surahCardDecoration = BoxDecoration(
    color: cardBrown.withOpacity(0.85),
    borderRadius: BorderRadius.circular(18),
    border: Border.all(color: primaryGold, width: 1.2),
    boxShadow: [
      BoxShadow(color: Colors.black38, blurRadius: 8, offset: Offset(0, 5)),
    ],
  );

  /// ================= THEME =================

  static ThemeData theme = ThemeData(
    scaffoldBackgroundColor: creamBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: darkBrown,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: "Amiri",
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: primaryGold,
      ),
    ),
  );
}
