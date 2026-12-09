
import 'package:flutter/material.dart';

class GazetteColors {
  // BRAND FOUNDATION
  static const Color obsidian = Color(0xFF111111);
  static const Color burgundy = Color(0xFF681D32);

  // METALLIC DETAILS
  static const Color agedGold = Color(0xFFB49A70);
  static const Color vintageSilver = Color(0xFFA6A6A6);

  // EDITORIAL SURFACES
  static const Color antiquePaper = Color(0xFFD5D0C8);
  static const Color editorialWhite = Color(0xFFF5F5F3);

  // TEXT
  static const Color primaryText = Color(0xFF111111);
  static const Color secondaryText = Color(0xFF55514E);
  static const Color inverseText = Color(0xFFF5F5F3);

  // INTERFACE
  static const Color divider = Color(0xFFA6A6A6);
  static const Color subtleSurface = Color(0xFFE5E1DA);
}

class GazetteTypography {
  static const String _editorialFont = 'Cormorant Garamond';
  static const String _uiFont = 'Manrope';
  static const String _monoFont = 'IBM Plex Mono';

  // MASTHEAD & EDITORIAL HEADLINES

  static const TextStyle masthead = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 42,
    fontWeight: FontWeight.w700,
    color: GazetteColors.obsidian,
    height: 1.0,
    letterSpacing: -1.0,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: GazetteColors.obsidian,
    height: 1.1,
    letterSpacing: -0.4,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 25,
    fontWeight: FontWeight.w600,
    color: GazetteColors.burgundy,
    height: 1.2,
  );

  static const TextStyle editorialDeck = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 19,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    color: GazetteColors.secondaryText,
    height: 1.4,
  );

  // BODY & READING

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _uiFont,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: GazetteColors.primaryText,
    height: 1.6,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _uiFont,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: GazetteColors.primaryText,
    height: 1.5,
  );

  static const TextStyle bodySecondary = TextStyle(
    fontFamily: _uiFont,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: GazetteColors.secondaryText,
    height: 1.45,
  );

  // INTERFACE

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: _uiFont,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.6,
  );

  // EDITORIAL METADATA

  static const TextStyle metadata = TextStyle(
    fontFamily: _monoFont,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: GazetteColors.secondaryText,
    letterSpacing: 0.3,
  );

  static const TextStyle issueLabel = TextStyle(
    fontFamily: _monoFont,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: GazetteColors.burgundy,
    letterSpacing: 1.0,
  );

  // QUOTES & SIGNATURE

  static const TextStyle personalQuote = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 22,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    color: GazetteColors.burgundy,
    height: 1.4,
  );
}
