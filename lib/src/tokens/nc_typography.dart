import 'package:flutter/painting.dart';

import 'nc_colors.dart';

/// Trasforma uno stile base applicando un font (es. da google_fonts):
/// `(s) => GoogleFonts.barlowCondensed(textStyle: s)`.
typedef NcFontApplier = TextStyle Function(TextStyle base);

/// Tipografia: titoli e bottoni in un display condensato e maiuscolo
/// (consigliati Barlow Condensed, Bebas Neue, Oswald), testo in un sans
/// geometrico (consigliati Figtree, Inter).
class NcTypography {
  const NcTypography({
    required this.hero,
    required this.display,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.label,
    required this.caption,
    required this.numeric,
    required this.button,
  });

  final TextStyle hero;
  final TextStyle display;
  final TextStyle title;
  final TextStyle subtitle;
  final TextStyle body;

  /// Etichette maiuscole piccole (kicker, badge, nomi campi).
  final TextStyle label;
  final TextStyle caption;
  final TextStyle numeric;

  /// Testo dei bottoni: display condensato.
  final TextStyle button;

  factory NcTypography.build({
    String? displayFamily,
    String? bodyFamily,
    NcFontApplier? displayFont,
    NcFontApplier? bodyFont,
  }) {
    TextStyle d(TextStyle s) =>
        displayFont?.call(s) ?? s.copyWith(fontFamily: displayFamily);
    TextStyle b(TextStyle s) => bodyFont?.call(s) ?? s.copyWith(fontFamily: bodyFamily);

    return NcTypography(
      hero: d(const TextStyle(fontSize: 56, fontWeight: FontWeight.w800, height: 0.95, letterSpacing: 0.5, color: NcColors.text)),
      display: d(const TextStyle(fontSize: 36, fontWeight: FontWeight.w800, height: 1, letterSpacing: 0.4, color: NcColors.text)),
      title: d(const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, height: 1.1, letterSpacing: 0.3, color: NcColors.text)),
      subtitle: b(const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, height: 1.35, color: NcColors.text)),
      body: b(const TextStyle(fontSize: 14, fontWeight: FontWeight.w400, height: 1.5, color: NcColors.textMuted)),
      label: d(const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 1.6, color: NcColors.text)),
      caption: b(const TextStyle(fontSize: 12, fontWeight: FontWeight.w400, height: 1.45, color: NcColors.textFaint)),
      numeric: d(const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        fontFeatures: [FontFeature.tabularFigures()],
        color: NcColors.money,
      )),
      button: d(const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: 1.2, color: NcColors.text)),
    );
  }

  static final NcTypography standard = NcTypography.build();
}
