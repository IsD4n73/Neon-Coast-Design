import 'package:flutter/material.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Barra a segmenti stile HUD (salute, armatura, stamina, progresso...).
class NcStatBar extends StatelessWidget {
  const NcStatBar({
    super.key,
    required this.value,
    this.label,
    this.color,
    this.segments = 10,
    this.height = 8,
    this.showValue = true,
  }) : assert(value >= 0 && value <= 1);

  /// Valore tra 0 e 1.
  final double value;
  final String? label;
  final Color? color;
  final int segments;
  final double height;
  final bool showValue;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final c = color ?? nc.secondary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null || showValue)
          Padding(
            padding: const EdgeInsets.only(bottom: NcSpacing.xs + 2),
            child: Row(
              children: [
                if (label != null) Text(label!.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
                const Spacer(),
                if (showValue) Text('${(value * 100).round()}%', style: nc.typography.label.copyWith(fontSize: 12, color: c)),
              ],
            ),
          ),
        TweenAnimationBuilder<double>(
          tween: Tween(end: value),
          duration: NcMotion.slow,
          curve: NcMotion.smooth,
          builder: (context, v, _) => Row(
            children: List.generate(segments, (i) {
              final segStart = i / segments;
              final fill = ((v - segStart) * segments).clamp(0.0, 1.0);
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: i == segments - 1 ? 0 : 3),
                  child: Transform(
                    transform: Matrix4.skewX(-0.3),
                    child: Container(
                      height: height,
                      decoration: BoxDecoration(
                        color: nc.raised,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: fill,
                        child: Container(
                          decoration: BoxDecoration(
                            color: c,
                            borderRadius: BorderRadius.circular(2),
                            boxShadow: fill > 0 && nc.glowIntensity > 0
                                ? [BoxShadow(color: c.withValues(alpha: 0.6), blurRadius: 6 * nc.glowIntensity)]
                                : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

/// Indicatore a stelle del "livello di allerta" (0..max). Le stelle attive pulsano.
class NcHeatLevel extends StatefulWidget {
  const NcHeatLevel({super.key, required this.level, this.max = 5, this.size = 22, this.color});

  final int level;
  final int max;
  final double size;
  final Color? color;

  @override
  State<NcHeatLevel> createState() => _NcHeatLevelState();
}

class _NcHeatLevelState extends State<NcHeatLevel> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.color ?? context.nc.accent;
    final glow = context.nc.glowIntensity;
    return Semantics(
      label: context.ncStrings.heatLevel(widget.level, widget.max),
      child: AnimatedBuilder(
        animation: _pulse,
        builder: (context, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(widget.max, (i) {
            final active = i < widget.level;
            final t = active ? 0.6 + 0.4 * _pulse.value : 1.0;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1.5),
              child: Icon(
                active ? Icons.star_rounded : Icons.star_outline_rounded,
                size: widget.size,
                color: active ? c.withValues(alpha: t) : NcColors.white.withValues(alpha: 0.25),
                shadows: active && glow > 0 ? [Shadow(color: c.withValues(alpha: 0.8 * t), blurRadius: 12 * glow)] : null,
              ),
            );
          }),
        ),
      ),
    );
  }
}

/// Contatore di denaro animato che "scorre" verso il nuovo valore.
class NcMoneyCounter extends StatelessWidget {
  const NcMoneyCounter({
    super.key,
    required this.amount,
    this.currency = r'$',
    this.style,
    this.duration = const Duration(milliseconds: 900),
  });

  final int amount;
  final String currency;
  final TextStyle? style;
  final Duration duration;

  static String format(int v) {
    final s = v.abs().toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return (v < 0 ? '-' : '') + buf.toString();
  }

  @override
  Widget build(BuildContext context) {
    final st = style ?? context.nc.typography.numeric;
    final glow = context.nc.glowIntensity;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: amount.toDouble()),
      duration: duration,
      curve: Curves.easeOutExpo,
      builder: (context, v, _) => Text(
        '$currency${format(v.round())}',
        style: glow > 0
            ? st.copyWith(shadows: [Shadow(color: (st.color ?? NcColors.money).withValues(alpha: 0.6), blurRadius: 14 * glow)])
            : st,
      ),
    );
  }
}
