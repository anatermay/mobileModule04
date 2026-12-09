import 'package:flutter/material.dart';

class AppColors {
  // Protagonistas
  static const Color primaryColor = Color(0xFF243B32); // Forest
  static const Color darkAreas = Color(0xFF35483A); // Forest suave / áreas oscuras
  static const Color mainLightlyBackground = Color(0xFFF2EBDD); // Parchment
  static const Color warmAreas = Color(0xFFE5D9C2); // Parchment cálido / tarjetas
  static const Color mainText = Color(0xFF282820); // Tinta oscura legible

  // Acentos y estados
  static const Color emphasis = Color(0xFFB39457); // Oro
  static const Color secondaryStates = Color(0xFFA4AD91); // Sage
  static const Color deepAcent = Color(0xFF713F49); // Borgoña
  static const Color divisors = Color(0xFFB8B8AD); // Moon Silver
}

class AppTypography {
  static const String _editorialFont = 'Cormorant Garamond';
  static const String _uiFont = 'Manrope';

  // --- EDITORIAL Y TÍTULOS (Cormorant Garamond) ---
  static const TextStyle displayTitle = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 34,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
    height: 1.15,
    letterSpacing: -0.3,
    wordSpacing: 1.0, // Aire sutil entre palabras para estilo literario
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
    height: 1.2,
    letterSpacing: 0.0,
    wordSpacing: 0.5,
  );

  static const TextStyle narrativeQuote = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 20,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w500,
    color: AppColors.deepAcent, // Borgoña como acento narrativo
    height: 1.35,
    letterSpacing: 0.2,
    wordSpacing: 0.8,
  );

  // --- INTERFAZ Y LECTURA (Manrope) ---
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _uiFont,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.mainText,
    height: 1.5,
    letterSpacing: 0.1,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _uiFont,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.mainText,
    height: 1.45,
    letterSpacing: 0.15,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: _uiFont,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  static const TextStyle captionMeta = TextStyle(
    fontFamily: _uiFont,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.darkAreas,
    letterSpacing: 0.4,
  );
}
