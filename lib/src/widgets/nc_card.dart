import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/nc_theme.dart';
import '../tokens/nc_gradients.dart';
import '../tokens/nc_spacing.dart';

/// Pannello piatto con bordo sottile. Opzioni:
/// - [accentTop]: barra colorata in alto (colore primario o [accentColor]);
/// - [gradientBorder]: bordo con il gradiente del tema;
/// - [blur] > 0: effetto vetro sfocato sopra contenuti illustrati.
class NcCard extends StatelessWidget {
  const NcCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(NcSpacing.lg),
    this.accentTop = false,
    this.accentColor,
    this.gradientBorder = false,
    this.glow = false,
    this.blur = 0,
    this.elevated = true,
    this.onTap,
    this.borderRadius = NcRadii.smAll,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool accentTop;
  final Color? accentColor;
  final bool gradientBorder;
  final bool glow;
  final double blur;
  final bool elevated;
  final VoidCallback? onTap;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    const borderWidth = 1.5;
    final glass = blur > 0;

    Widget body = Container(
      decoration: BoxDecoration(
        color: glass ? nc.surface.withValues(alpha: 0.6) : nc.surface,
        border: gradientBorder ? null : Border.all(color: nc.line),
        borderRadius: gradientBorder ? null : borderRadius,
      ),
      child: glass
          ? DecoratedBox(
              decoration: const BoxDecoration(gradient: NcGradients.glass),
              child: Padding(padding: padding, child: child),
            )
          : Padding(padding: padding, child: child),
    );

    if (glass) {
      body = BackdropFilter(filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur), child: body);
    }

    if (accentTop) {
      body = Stack(
        children: [
          body,
          Positioned(top: 0, left: 0, right: 0, height: 3, child: ColoredBox(color: accentColor ?? nc.primary)),
        ],
      );
    }

    body = ClipRRect(borderRadius: borderRadius, child: body);

    if (gradientBorder) {
      body = Container(
        padding: const EdgeInsets.all(borderWidth),
        decoration: BoxDecoration(gradient: nc.primaryGradient, borderRadius: borderRadius),
        child: body,
      );
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: glow && nc.glowIntensity > 0
            ? NcShadows.glow(nc.primary, intensity: 0.7 * nc.glowIntensity)
            : elevated
                ? NcShadows.soft
                : const [],
      ),
      child: onTap == null
          ? body
          : Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: onTap, borderRadius: borderRadius, child: body),
            ),
    );
  }
}
