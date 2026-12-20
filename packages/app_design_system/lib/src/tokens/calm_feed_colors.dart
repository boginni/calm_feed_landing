import 'package:flutter/material.dart';

/// The Calm Feed [ColorScheme]: green primary, amber secondary, teal tertiary.
///
/// The roles it doesn't set (the surface containers, fixed colors, dim and
/// bright surfaces) come from [ColorScheme.fromSeed] with the same green, so
/// the whole Material 3 scheme stays in one family.
class CalmFeedColors {
  const CalmFeedColors({this.seedColor = const Color(0xFF006D38)});

  final Color seedColor;

  ColorScheme get light {
    return ColorScheme.fromSeed(seedColor: seedColor).copyWith(
      primary: const Color(0xFF006D38),
      onPrimary: const Color(0xFFFAFDFD),
      primaryContainer: const Color(0xFFC3FFCF),
      onPrimaryContainer: const Color(0xFF005229),
      secondary: const Color(0xFF875200),
      onSecondary: const Color(0xFFFAFDFD),
      secondaryContainer: const Color(0xFFFFDDBA),
      onSecondaryContainer: const Color(0xFF2B1700),
      tertiary: const Color(0xFF3A656F),
      onTertiary: const Color(0xFFFAFDFD),
      tertiaryContainer: const Color(0xFFBEEAF6),
      onTertiaryContainer: const Color(0xFF001F25),
      error: const Color(0xFFAB3237),
      onError: const Color(0xFFFAFDFD),
      errorContainer: const Color(0xFFFFDAD8),
      onErrorContainer: const Color(0xFF410006),
      surface: const Color(0xFFFAFDFD),
      onSurface: const Color(0xFF191C1D),
      surfaceContainerHighest: const Color(0xFFDDE5DA),
      onSurfaceVariant: const Color(0xFF414941),
      outline: const Color(0xFF717971),
      outlineVariant: const Color(0xFFC1C9BF),
      inverseSurface: const Color(0xFF2E3132),
      onInverseSurface: const Color(0xFFEFF1F1),
      inversePrimary: const Color(0xFF54DF88),
      surfaceTint: const Color(0xFF006D38),
      shadow: const Color(0xFF000000),
      scrim: const Color(0xFF000000),
    );
  }

  ColorScheme get dark {
    return ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFF54DF88),
      onPrimary: const Color(0xFF00391A),
      primaryContainer: const Color(0xFF005229),
      onPrimaryContainer: const Color(0xFF73FDA2),
      secondary: const Color(0xFFFFB867),
      onSecondary: const Color(0xFF482900),
      secondaryContainer: const Color(0xFF673D00),
      onSecondaryContainer: const Color(0xFFFFDDBA),
      tertiary: const Color(0xFFA2CED9),
      onTertiary: const Color(0xFF01363F),
      tertiaryContainer: const Color(0xFF204D56),
      onTertiaryContainer: const Color(0xFFBEEAF6),
      error: const Color(0xFFFFB3B0),
      onError: const Color(0xFF680010),
      errorContainer: const Color(0xFF8A1922),
      onErrorContainer: const Color(0xFFFFDAD8),
      surface: const Color(0xFF191C1D),
      onSurface: const Color(0xFFC4C7C7),
      surfaceContainerHighest: const Color(0xFF414941),
      onSurfaceVariant: const Color(0xFFC1C9BF),
      outline: const Color(0xFF8B938A),
      outlineVariant: const Color(0xFF414941),
      inverseSurface: const Color(0xFFE1E3E3),
      onInverseSurface: const Color(0xFF343738),
      inversePrimary: const Color(0xFF006D38),
      surfaceTint: const Color(0xFF54DF88),
      shadow: const Color(0xFF000000),
      scrim: const Color(0xFF000000),
    );
  }
}
