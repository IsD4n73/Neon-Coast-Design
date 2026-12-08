import 'package:flutter/painting.dart';

/// Palette: interfacce blu notte, accento rosa, rombo dorato.
/// I colori del tramonto restano per illustrazioni e dettagli.
abstract final class NcColors {
  // --- Superfici (dal più scuro al più chiaro) ---
  static const night = Color(0xFF10121F); // sfondo pagina
  static const dusk = Color(0xFF1A1C2E); // pannelli / card
  static const panel = Color(0xFF232639); // input, bottoni secondari
  static const panelHover = Color(0xFF2B2E44);
  static const line = Color(0xFF34374F); // bordi e divisori
  static const duskPurple = Color(0xFF2A1F45);

  // --- Accenti ---
  static const rose = Color(0xFFCC5590); // primario
  static const roseDeep = Color(0xFF8A3D66);
  static const onRose = Color(0xFF1A1020); // testo su primario
  static const gold = Color(0xFFE8B53A); // rombo, stelle, highlight

  // --- Testo ---
  static const text = Color(0xFFE9E8F0);
  static const textMuted = Color(0xFF9193AA);
  static const textFaint = Color(0xFF63667F);

  // --- Tramonto (illustrazioni, gradienti) ---
  static const sunsetPink = Color(0xFFFF3E8A);
  static const hotMagenta = Color(0xFFD6207F);
  static const sunsetOrange = Color(0xFFFF7A3D);
  static const goldenHour = Color(0xFFFFC145);
  static const coral = Color(0xFFFF6F61);
  static const neonViolet = Color(0xFF9B5CFF);

  // --- Oceano / palme ---
  static const oceanTeal = Color(0xFF2CC5B8);
  static const lagoon = Color(0xFF00A8C6);
  static const deepSea = Color(0xFF0A4D68);
  static const palmGreen = Color(0xFF3CC47C);

  // --- Neutri ---
  static const sand = Color(0xFFF5E6C8);
  static const white = Color(0xFFFFFFFF);
  static const glass = Color(0x14FFFFFF);
  static const glassBorder = line;

  // Alias storici
  static const fog = textMuted;
  static const smoke = textFaint;

  // --- Semantici ---
  static const money = Color(0xFF52D483);
  static const danger = Color(0xFFE5484D);
  static const warning = gold;
  static const info = oceanTeal;
}
