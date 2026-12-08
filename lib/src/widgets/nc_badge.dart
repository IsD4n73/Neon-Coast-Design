import 'package:flutter/material.dart';

import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Etichetta compatta (es. "NEW", "HOT", "+$500").
class NcBadge extends StatelessWidget {
  const NcBadge({super.key, required this.label, this.color, this.icon, this.solid = false});

  final String label;
  final Color? color;
  final IconData? icon;
  final bool solid;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final c = color ?? nc.primary;
    final fg = solid ? NcColors.onRose : c;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: NcSpacing.sm, vertical: 3),
      decoration: BoxDecoration(
        color: solid ? c : c.withValues(alpha: 0.12),
        border: Border.all(color: c.withValues(alpha: solid ? 1 : 0.45)),
        borderRadius: NcRadii.smAll,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: NcSpacing.xs),
          ],
          Text(label.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, letterSpacing: 1.2, color: fg)),
        ],
      ),
    );
  }
}

/// Chip selezionabile per filtri e categorie.
class NcChip extends StatelessWidget {
  const NcChip({super.key, required this.label, required this.selected, required this.onTap, this.icon});

  final String label;
  /// Chip attiva: riempita con il colore primario.
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final fg = selected ? nc.onPrimary : NcColors.textMuted;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: NcMotion.fast,
          padding: const EdgeInsets.symmetric(horizontal: NcSpacing.md, vertical: NcSpacing.sm - 1),
          decoration: BoxDecoration(
            color: selected ? nc.primary : nc.raised,
            border: Border.all(color: selected ? nc.primary : nc.line),
            borderRadius: NcRadii.smAll,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 14, color: fg),
                const SizedBox(width: NcSpacing.xs),
              ],
              Text(label.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 13, letterSpacing: 1, color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}
