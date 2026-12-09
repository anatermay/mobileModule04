
import 'package:flutter/material.dart';

class GrungeColors {
  // Protagonistas
  static const Color primaryColor = Color(0xFF242323);
  static const Color darkAreas = Color(0xFF353333);
  static const Color background = Color(0xFFE8E1D5);
  static const Color warmAreas = Color(0xFFC9C0B4);
  static const Color mainText = Color(0xFF211F20);

  // Acentos
  static const Color emphasis = Color(0xFF762F3D);
  static const Color secondaryAccent = Color(0xFFA45E45);
  static const Color olive = Color(0xFF77765D);
  static const Color dividers = Color(0xFF92918C);
}

class GrungeTypography {
  static const String _editorialFont = 'Cormorant Garamond';
  static const String _uiFont = 'Manrope';

  // Títulos editoriales
  static const TextStyle displayTitle = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 36,
    fontWeight: FontWeight.w700,
    color: GrungeColors.primaryColor,
    height: 1.1,
    letterSpacing: -0.5,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 25,
    fontWeight: FontWeight.w700,
    color: GrungeColors.primaryColor,
    height: 1.2,
  );

  static const TextStyle narrativeQuote = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 21,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w600,
    color: GrungeColors.emphasis,
    height: 1.4,
    letterSpacing: 0.2,
  );

  // Interfaz y lectura
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _uiFont,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: GrungeColors.mainText,
    height: 1.55,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _uiFont,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: GrungeColors.mainText,
    height: 1.45,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: _uiFont,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.8,
  );

  static const TextStyle captionMeta = TextStyle(
    fontFamily: _uiFont,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: GrungeColors.darkAreas,
    letterSpacing: 0.5,
  );
}
