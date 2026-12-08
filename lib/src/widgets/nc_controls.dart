import 'package:flutter/material.dart';

import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Interruttore squadrato: traccia primaria quando attivo.
class NcSwitch extends StatelessWidget {
  const NcSwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Semantics(
      toggled: value,
      child: MouseRegion(
        cursor: onChanged == null ? SystemMouseCursors.basic : SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onChanged == null ? null : () => onChanged!(!value),
          child: AnimatedContainer(
            duration: NcMotion.normal,
            width: 48,
            height: 26,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: value ? nc.primary : nc.raised,
              borderRadius: NcRadii.smAll,
              border: Border.all(color: value ? nc.primary : nc.line),
              boxShadow: value ? NcShadows.glow(nc.primary, intensity: 0.4 * nc.glowIntensity) : const [],
            ),
            child: AnimatedAlign(
              duration: NcMotion.normal,
              curve: NcMotion.smooth,
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: value ? nc.onPrimary : NcColors.textMuted,
                  borderRadius: const BorderRadius.all(Radius.circular(1)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Riga impostazioni: icona, titolo, sottotitolo, controllo a destra.
class NcListTile extends StatelessWidget {
  const NcListTile({super.key, required this.title, this.subtitle, this.icon, this.trailing, this.onTap, this.iconColor});

  final String title;
  final String? subtitle;
  final IconData? icon;
  final Widget? trailing;
  final VoidCallback? onTap;
  /// Colore dell'icona e del suo riquadro; default il primario.
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final ic = iconColor ?? nc.primary;
    return InkWell(
      onTap: onTap,
      borderRadius: NcRadii.smAll,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: NcSpacing.md, horizontal: NcSpacing.xs),
        child: Row(
          children: [
            if (icon != null) ...[
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: ic.withValues(alpha: 0.12),
                  border: Border.all(color: ic.withValues(alpha: 0.3)),
                  borderRadius: NcRadii.smAll,
                ),
                child: Icon(icon, color: ic, size: 19),
              ),
              const SizedBox(width: NcSpacing.md),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: nc.typography.subtitle),
                  if (subtitle != null) Text(subtitle!, style: nc.typography.caption.copyWith(color: NcColors.textMuted)),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

enum NcAvatarShape { square, circle }

/// Avatar quadrato (default) o tondo, con bordo opzionale e indicatore "online".
class NcAvatar extends StatelessWidget {
  const NcAvatar({
    super.key,
    this.image,
    this.initials,
    this.size = 48,
    this.online = false,
    this.ring = true,
    this.shape = NcAvatarShape.square,
  });

  final ImageProvider? image;
  final String? initials;
  final double size;
  final bool online;
  final bool ring;
  final NcAvatarShape shape;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final circle = shape == NcAvatarShape.circle;
    final radius = circle ? null : NcRadii.smAll;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: circle ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: radius,
              color: nc.raised,
              border: Border.all(color: ring ? nc.line : Colors.transparent, width: 1.5),
              image: image == null ? null : DecorationImage(image: image!, fit: BoxFit.cover),
            ),
            alignment: Alignment.center,
            child: image == null && initials != null
                ? Text(initials!, style: nc.typography.label.copyWith(fontSize: size * 0.34, letterSpacing: 0.5))
                : null,
          ),
          if (online)
            Positioned(
              right: -2,
              bottom: -2,
              child: Container(
                width: size * 0.26,
                height: size * 0.26,
                decoration: BoxDecoration(
                  color: NcColors.palmGreen,
                  shape: circle ? BoxShape.circle : BoxShape.rectangle,
                  border: Border.all(color: nc.surface, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Voce di [NcBottomNav]: icona ed etichetta.
class NcNavItem {
  const NcNavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

/// Barra di navigazione inferiore: pannello scuro, voce attiva con barra
/// primaria in alto e testo condensato.
class NcBottomNav extends StatelessWidget {
  const NcBottomNav({super.key, required this.items, required this.currentIndex, required this.onTap});

  final List<NcNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Container(
      decoration: BoxDecoration(
        color: nc.surface,
        border: Border(top: BorderSide(color: nc.line)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: List.generate(items.length, (i) {
            final selected = i == currentIndex;
            final item = items[i];
            final c = selected ? nc.primary : NcColors.textFaint;
            return Expanded(
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(i),
                  child: AnimatedContainer(
                    duration: NcMotion.fast,
                    height: 62,
                    decoration: BoxDecoration(
                      border: Border(top: BorderSide(color: selected ? nc.primary : Colors.transparent, width: 3)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(item.icon, color: c, size: 22),
                        const SizedBox(height: 3),
                        Text(
                          item.label.toUpperCase(),
                          overflow: TextOverflow.fade,
                          softWrap: false,
                          style: nc.typography.label.copyWith(fontSize: 11, letterSpacing: 1, color: c),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
