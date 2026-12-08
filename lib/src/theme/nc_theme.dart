import 'package:flutter/material.dart';

import '../tokens/nc_colors.dart';
import '../tokens/nc_gradients.dart';
import '../tokens/nc_spacing.dart';
import '../tokens/nc_typography.dart';
import 'nc_strings.dart';

/// Estensione di tema che porta i token Neon Coast dentro [ThemeData].
@immutable
class NcTheme extends ThemeExtension<NcTheme> {
  const NcTheme({
    required this.typography,
    this.primary = NcColors.rose,
    this.onPrimary = NcColors.onRose,
    this.secondary = NcColors.oceanTeal,
    this.accent = NcColors.gold,
    this.surface = NcColors.dusk,
    this.raised = NcColors.panel,
    this.line = NcColors.line,
    this.background = NcColors.night,
    this.primaryGradient = NcGradients.sunset,
    this.secondaryGradient = NcGradients.ocean,
    this.glowIntensity = 0,
    this.strings = NcStrings.italian,
  });

  final NcTypography typography;
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color accent;

  /// Colore dei pannelli/card.
  final Color surface;

  /// Colore di input e bottoni secondari, un gradino sopra [surface].
  final Color raised;
  final Color line;
  final Color background;
  final Gradient primaryGradient;
  final Gradient secondaryGradient;

  /// Aloni luminosi "neon": 0 = spenti (default), 1 = normali, >1 = più intensi.
  final double glowIntensity;

  /// Testi dei widget; sovrascrivibili per sottoalbero con NcStringsScope.
  final NcStrings strings;

  static NcTheme of(BuildContext context) =>
      Theme.of(context).extension<NcTheme>() ?? NcTheme(typography: NcTypography.standard);

  @override
  NcTheme copyWith({
    NcTypography? typography,
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? accent,
    Color? surface,
    Color? raised,
    Color? line,
    Color? background,
    Gradient? primaryGradient,
    Gradient? secondaryGradient,
    double? glowIntensity,
    NcStrings? strings,
  }) =>
      NcTheme(
        typography: typography ?? this.typography,
        primary: primary ?? this.primary,
        onPrimary: onPrimary ?? this.onPrimary,
        secondary: secondary ?? this.secondary,
        accent: accent ?? this.accent,
        surface: surface ?? this.surface,
        raised: raised ?? this.raised,
        line: line ?? this.line,
        background: background ?? this.background,
        primaryGradient: primaryGradient ?? this.primaryGradient,
        secondaryGradient: secondaryGradient ?? this.secondaryGradient,
        glowIntensity: glowIntensity ?? this.glowIntensity,
        strings: strings ?? this.strings,
      );

  @override
  NcTheme lerp(NcTheme? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return NcTheme(
      typography: t < 0.5 ? typography : other.typography,
      primary: c(primary, other.primary),
      onPrimary: c(onPrimary, other.onPrimary),
      secondary: c(secondary, other.secondary),
      accent: c(accent, other.accent),
      surface: c(surface, other.surface),
      raised: c(raised, other.raised),
      line: c(line, other.line),
      background: c(background, other.background),
      primaryGradient: Gradient.lerp(primaryGradient, other.primaryGradient, t)!,
      secondaryGradient: Gradient.lerp(secondaryGradient, other.secondaryGradient, t)!,
      glowIntensity: glowIntensity + (other.glowIntensity - glowIntensity) * t,
      strings: t < 0.5 ? strings : other.strings,
    );
  }
}

extension NcThemeContext on BuildContext {
  NcTheme get nc => NcTheme.of(this);
}

/// Costruisce un [ThemeData] Material 3 completo in stile Neon Coast.
abstract final class NcThemeData {
  static ThemeData dark({
    String? displayFamily,
    String? bodyFamily,
    NcFontApplier? displayFont,
    NcFontApplier? bodyFont,
    NcStrings strings = NcStrings.italian,
    NcTheme? override,
  }) {
    final typo = NcTypography.build(
      displayFamily: displayFamily,
      bodyFamily: bodyFamily,
      displayFont: displayFont,
      bodyFont: bodyFont,
    );
    final nc = override ?? NcTheme(typography: typo, strings: strings);

    final scheme = ColorScheme.fromSeed(seedColor: nc.primary, brightness: Brightness.dark).copyWith(
      primary: nc.primary,
      onPrimary: nc.onPrimary,
      secondary: nc.secondary,
      tertiary: nc.accent,
      surface: nc.surface,
      error: NcColors.danger,
      onSurface: NcColors.text,
      outline: nc.line,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: nc.background,
      fontFamily: bodyFamily,
      textTheme: TextTheme(
        displayLarge: nc.typography.hero,
        displayMedium: nc.typography.display,
        titleLarge: nc.typography.title,
        titleMedium: nc.typography.subtitle,
        bodyMedium: nc.typography.body,
        labelLarge: nc.typography.label,
        bodySmall: nc.typography.caption,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: nc.typography.title,
      ),
      dividerTheme: DividerThemeData(color: nc.line, thickness: 1, space: 1),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: nc.primary,
        selectionColor: nc.primary.withValues(alpha: 0.35),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: nc.raised,
        contentTextStyle: nc.typography.body.copyWith(color: NcColors.text),
        shape: const RoundedRectangleBorder(borderRadius: NcRadii.smAll),
        behavior: SnackBarBehavior.floating,
      ),
      extensions: [nc],
    );
  }
}
