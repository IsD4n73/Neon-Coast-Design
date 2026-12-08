import 'package:flutter/animation.dart';
import 'package:flutter/painting.dart';

import 'nc_colors.dart';

/// Scala di spaziatura su griglia da 4.
abstract final class NcSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
}

/// Angoli quasi retti: lo stile è squadrato.
abstract final class NcRadii {
  static const double sm = 2;
  static const double md = 4;
  static const double lg = 8;
  static const double pill = 999;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
}

/// Ombre del sistema: soft per i pannelli, lift per hover, glow per l'alone neon.
abstract final class NcShadows {
  /// Alone colorato "neon". Con [intensity] <= 0 non disegna nulla.
  static List<BoxShadow> glow(Color color, {double intensity = 1}) => intensity <= 0
      ? const []
      : [
          BoxShadow(color: color.withValues(alpha: 0.55 * intensity), blurRadius: 18 * intensity, spreadRadius: -2),
          BoxShadow(color: color.withValues(alpha: 0.25 * intensity), blurRadius: 40 * intensity, spreadRadius: 2),
        ];

  /// Ombra scura morbida per pannelli e superfici.
  static const List<BoxShadow> soft = [
    BoxShadow(color: Color(0x66000000), blurRadius: 24, offset: Offset(0, 12)),
  ];

  /// Ombra scura leggera per hover/pressione al posto del glow.
  static const List<BoxShadow> lift = [
    BoxShadow(color: Color(0x80000000), blurRadius: 14, offset: Offset(0, 6)),
  ];

  static List<BoxShadow> get pinkGlow => glow(NcColors.sunsetPink);
  static List<BoxShadow> get tealGlow => glow(NcColors.oceanTeal);
}

abstract final class NcMotion {
  static const Duration fast = Duration(milliseconds: 120);
  static const Duration normal = Duration(milliseconds: 240);
  static const Duration slow = Duration(milliseconds: 480);
  static const Curve snappy = Curves.easeOutBack;
  static const Curve smooth = Curves.easeOutCubic;
}
