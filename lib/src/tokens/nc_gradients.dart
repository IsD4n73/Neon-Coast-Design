import 'package:flutter/painting.dart';

import 'nc_colors.dart';

abstract final class NcGradients {
  /// Il gradiente "firma": arancio → rosa → viola.
  static const sunset = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [NcColors.goldenHour, NcColors.sunsetOrange, NcColors.sunsetPink, NcColors.neonViolet],
    stops: [0.0, 0.3, 0.65, 1.0],
  );

  static const ocean = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [NcColors.oceanTeal, NcColors.lagoon, NcColors.deepSea],
  );

  static const nightDrive = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [NcColors.duskPurple, NcColors.dusk, NcColors.night],
  );

  /// Cielo per sfondi a tutto schermo.
  static const sky = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [NcColors.night, NcColors.duskPurple, NcColors.hotMagenta, NcColors.sunsetOrange],
    stops: [0.0, 0.45, 0.8, 1.0],
  );

  static const money = LinearGradient(
    colors: [NcColors.palmGreen, NcColors.money],
  );

  static const glass = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x26FFFFFF), Color(0x0AFFFFFF)],
  );
}
