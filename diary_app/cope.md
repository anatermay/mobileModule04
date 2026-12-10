android/app/build.gradle.kts
android/app/build.gradle.kts.bak
android/app/google-services.json
lib/app/app.dart
lib/app/app_router.dart
lib/firebase/firebase_options.dart
lib/firebase/firebase_service.dart
lib/models/diary_entry.dart
lib/pages/entry_detail_page.dart
lib/pages/entry_editor_page.dart
lib/pages/login_page.dart
lib/pages/profile_page.dart
lib/repositories/diary_repository.dart
lib/services/auth_service.dart
linux/flutter/CMakeLists.txt
linux/flutter/generated_plugin_registrant.cc
linux/flutter/generated_plugin_registrant.h
linux/flutter/generated_plugins.cmake
linux/runner/CMakeLists.txt
linux/runner/main.cc
linux/runner/my_application.cc
linux/runner/my_application.h
web/icons/Icon-192.png
web/icons/Icon-512.png
web/icons/Icon-maskable-192.png
web/icons/Icon-maskable-512.png

android/app/src:
debug
main
profile

android/gradle/wrapper:
gradle-wrapper.properties

lib/core/constants:
app_constants.dart

lib/core/utils:
date_utils.dart

lib/user_interface/optional_themes:
aesthetics
anatermay.dart
music_groups
themes-manager.dart
theme_variables.dart

lib/user_interface/widgets:
diary_entry_title.dart
loading_indicator.dart

linux/flutter/ephemeral:
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('Esta versión está configurada para Android.');
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError('Plataforma no configurada para Firebase.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCLGctLWDXUXvQhQggJASnwwWF0kDsk6kk',
    appId: '1:491189360807:android:a1394f558b0e714f812382',
    messagingSenderId: '491189360807',
    projectId: 'diary-app-6d907',
    storageBucket: 'diary-app-6d907.firebasestorage.app',
  );
}

import 'package:flutter/material.dart';
import 'theme_variables.dart';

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

// MAIN THEME
const ThemeVariables mainTheme = ThemeVariables(
  // COLORS
  obsidian: GazetteColors.obsidian,
  burgundy: GazetteColors.burgundy,
  agedGold: GazetteColors.agedGold,
  vintageSilver: GazetteColors.vintageSilver,
  antiquePaper: GazetteColors.antiquePaper,
  editorialWhite: GazetteColors.editorialWhite,
  primaryText: GazetteColors.primaryText,
  secondaryText: GazetteColors.secondaryText,
  inverseText: GazetteColors.inverseText,
  divider: GazetteColors.divider,
  subtleSurface: GazetteColors.subtleSurface,

  // TYPOGRAPHY
  masthead: GazetteTypography.masthead,
  headline: GazetteTypography.headline,
  sectionTitle: GazetteTypography.sectionTitle,
  editorialDeck: GazetteTypography.editorialDeck,
  bodyLarge: GazetteTypography.bodyLarge,
  bodyMedium: GazetteTypography.bodyMedium,
  bodySecondary: GazetteTypography.bodySecondary,
  buttonLabel: GazetteTypography.buttonLabel,
  metadata: GazetteTypography.metadata,
  issueLabel: GazetteTypography.issueLabel,
  personalQuote: GazetteTypography.personalQuote,
);
import 'anatermay.dart';
import 'aesthetics/darkacademy.dart';
import 'aesthetics/grimoire.dart';
import 'aesthetics/minimalist.dart';
import 'music_groups/blackveilbrides.dart';
import 'music_groups/imminence.dart';
import 'music_groups/motionlessinwhite.dart';
import 'music_groups/nirvana.dart';
import 'music_groups/pinkfloyd.dart';
import 'music_groups/spiritbox.dart';
import 'music_groups/theprettyreckless.dart';
import 'music_groups/threedaysgrace.dart';
import 'theme_variables.dart';

enum AvailableThemes {
  main,
  darkacademy,
  grimoire,
  minimalist,
  blackveilbrides,
  imminence,
  motionlessinwhite,
  nirvana,
  pinkFloyd,
  spiritbox,
  theprettyreckless,
  threedaysgrace,
}

ThemeVariables rebuildTheme(AvailableThemes target) {
  return switch (target) {
    AvailableThemes.main => mainTheme,
    AvailableThemes.darkacademy => darkAcademyTheme,
    AvailableThemes.grimoire => grimoireTheme,
    AvailableThemes.minimalist => minimalistTheme,
    AvailableThemes.blackveilbrides => blackVeilBridesTheme,
    AvailableThemes.imminence => imminenceTheme,
    AvailableThemes.motionlessinwhite => motionlessTheme,
    AvailableThemes.nirvana => nirvanaTheme,
    AvailableThemes.pinkFloyd => pinkFloydTheme,
    AvailableThemes.spiritbox => spiritboxTheme,
    AvailableThemes.theprettyreckless => prettyRecklessTheme,
    AvailableThemes.threedaysgrace => threeDaysGraceTheme,
  };
}
import 'package:flutter/material.dart';

class ThemeVariables {
  // COLORS
  final Color obsidian;
  final Color burgundy;
  final Color agedGold;
  final Color vintageSilver;
  final Color antiquePaper;
  final Color editorialWhite;
  final Color primaryText;
  final Color secondaryText;
  final Color inverseText;
  final Color divider;
  final Color subtleSurface;

  // TYPOGRAPHY
  final TextStyle masthead;
  final TextStyle headline;
  final TextStyle sectionTitle;
  final TextStyle editorialDeck;
  final TextStyle bodyLarge;
  final TextStyle bodyMedium;
  final TextStyle bodySecondary;
  final TextStyle buttonLabel;
  final TextStyle metadata;
  final TextStyle issueLabel;
  final TextStyle personalQuote;

  const ThemeVariables({
    required this.obsidian,
    required this.burgundy,
    required this.agedGold,
    required this.vintageSilver,
    required this.antiquePaper,
    required this.editorialWhite,
    required this.primaryText,
    required this.secondaryText,
    required this.inverseText,
    required this.divider,
    required this.subtleSurface,
    required this.masthead,
    required this.headline,
    required this.sectionTitle,
    required this.editorialDeck,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySecondary,
    required this.buttonLabel,
    required this.metadata,
    required this.issueLabel,
    required this.personalQuote,
  });
}
