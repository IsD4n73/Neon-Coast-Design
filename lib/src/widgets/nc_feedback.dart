import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';
import 'nc_brand.dart';
import 'nc_button.dart';

enum NcAlertType { info, success, warning, danger }

/// Avviso dentro la pagina: barra colorata a sinistra, icona, titolo,
/// messaggio, azione opzionale e pulsante di chiusura.
class NcAlert extends StatelessWidget {
  const NcAlert({
    super.key,
    this.type = NcAlertType.info,
    this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.onClose,
  });

  /// Tipo: info, success, warning, danger (colore e icona).
  final NcAlertType type;
  final String? title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  /// Se presente mostra la X per chiudere.
  final VoidCallback? onClose;

  static (Color, IconData) styleOf(NcAlertType type) => switch (type) {
        NcAlertType.info => (NcColors.oceanTeal, Icons.info_outline_rounded),
        NcAlertType.success => (NcColors.palmGreen, Icons.check_circle_outline_rounded),
        NcAlertType.warning => (NcColors.gold, Icons.warning_amber_rounded),
        NcAlertType.danger => (NcColors.danger, Icons.error_outline_rounded),
      };

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final (c, icon) = styleOf(type);
    return Semantics(
      container: true,
      liveRegion: true,
      child: ClipRRect(
        borderRadius: NcRadii.smAll,
        child: Container(
          decoration: BoxDecoration(
            color: Color.alphaBlend(c.withValues(alpha: 0.08), nc.surface),
            border: Border(left: BorderSide(color: c, width: 3)),
          ),
          padding: const EdgeInsets.fromLTRB(NcSpacing.md, NcSpacing.md, NcSpacing.sm, NcSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: const EdgeInsets.only(top: 1), child: Icon(icon, color: c, size: 20)),
              const SizedBox(width: NcSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title != null) ...[
                      Text(title!.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 14, color: c)),
                      const SizedBox(height: 2),
                    ],
                    Text(message, style: nc.typography.body.copyWith(color: NcColors.text)),
                    if (actionLabel != null) ...[
                      const SizedBox(height: NcSpacing.sm),
                      NcButton(label: actionLabel!, size: NcButtonSize.small, variant: NcButtonVariant.secondary, onPressed: onAction),
                    ],
                  ],
                ),
              ),
              if (onClose != null)
                IconButton(
                  tooltip: context.ncStrings.close,
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.close_rounded, size: 18, color: NcColors.textMuted),
                  onPressed: onClose,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Barra di avanzamento piatta. Con [value] null è indeterminata
/// (un blocco che scorre).
class NcProgressBar extends StatefulWidget {
  const NcProgressBar({super.key, this.value, this.label, this.showPercent = true, this.color, this.height = 6});

  final double? value;
  final String? label;
  final bool showPercent;
  final Color? color;
  final double height;

  @override
  State<NcProgressBar> createState() => _NcProgressBarState();
}

class _NcProgressBarState extends State<NcProgressBar> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300));

  @override
  void initState() {
    super.initState();
    if (widget.value == null) _c.repeat();
  }

  @override
  void didUpdateWidget(NcProgressBar old) {
    super.didUpdateWidget(old);
    if (widget.value == null && !_c.isAnimating) _c.repeat();
    if (widget.value != null && _c.isAnimating) _c.stop();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final c = widget.color ?? nc.primary;
    final v = widget.value?.clamp(0.0, 1.0);
    final showHeader = widget.label != null || (widget.showPercent && v != null);

    final track = ClipRect(
      child: Container(
        height: widget.height,
        color: nc.raised,
        child: v != null
            ? Align(
                alignment: Alignment.centerLeft,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: v),
                  duration: NcMotion.normal,
                  curve: NcMotion.smooth,
                  builder: (_, value, _) => FractionallySizedBox(widthFactor: value, heightFactor: 1, child: ColoredBox(color: c)),
                ),
              )
            : AnimatedBuilder(
                animation: _c,
                builder: (_, _) => LayoutBuilder(
                  builder: (_, box) {
                    final w = box.maxWidth * 0.35;
                    final x = -w + (box.maxWidth + w) * Curves.easeInOut.transform(_c.value);
                    return Stack(children: [Positioned(left: x, top: 0, bottom: 0, width: w, child: ColoredBox(color: c))]);
                  },
                ),
              ),
      ),
    );

    return Semantics(
      label: widget.label,
      value: v == null ? null : '${(v * 100).round()}%',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showHeader)
            Padding(
              padding: const EdgeInsets.only(bottom: NcSpacing.sm),
              child: Row(
                children: [
                  if (widget.label != null)
                    Expanded(child: Text(widget.label!.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)))
                  else
                    const Spacer(),
                  if (widget.showPercent && v != null)
                    Text('${(v * 100).round()}%', style: nc.typography.label.copyWith(fontSize: 12, color: c)),
                ],
              ),
            ),
          track,
        ],
      ),
    );
  }
}

/// Indicatore di caricamento: tre rombi che pulsano in sequenza.
class NcSpinner extends StatefulWidget {
  const NcSpinner({super.key, this.size = 10, this.color});

  final double size;
  final Color? color;

  @override
  State<NcSpinner> createState() => _NcSpinnerState();
}

class _NcSpinnerState extends State<NcSpinner> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.color ?? context.nc.primary;
    return Semantics(
      label: context.ncStrings.loading,
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            // Ogni rombo è sfasato di un terzo di giro.
            final t = (math.sin((_c.value - i / 3) * 2 * math.pi) + 1) / 2;
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: widget.size * 0.25),
              child: Opacity(
                opacity: 0.3 + 0.7 * t,
                child: Transform.scale(scale: 0.7 + 0.3 * t, child: NcDiamond(size: widget.size, color: c)),
              ),
            );
          }),
        ),
      ),
    );
  }
}
