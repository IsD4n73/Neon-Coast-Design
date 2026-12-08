import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../tokens/nc_colors.dart';

/// Sfondo illustrato: cielo al tramonto, sole a strisce retrò,
/// oceano con riflessi e silhouette di palme. Tutto disegnato in codice.
class NcSunsetBackground extends StatelessWidget {
  const NcSunsetBackground({
    super.key,
    this.child,
    this.horizon = 0.62,
    this.palms = true,
    this.dim = 0.0,
  });

  final Widget? child;

  /// Posizione verticale dell'orizzonte (0..1).
  final double horizon;
  final bool palms;

  /// Velo scuro sopra l'illustrazione per migliorare la leggibilità (0..1).
  final double dim;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(child: CustomPaint(painter: _SunsetPainter(horizon: horizon, palms: palms))),
        if (dim > 0) ColoredBox(color: NcColors.night.withValues(alpha: dim)),
        ?child,
      ],
    );
  }
}

class _SunsetPainter extends CustomPainter {
  _SunsetPainter({required this.horizon, required this.palms});

  final double horizon;
  final bool palms;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final hy = h * horizon;

    // Cielo
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, hy),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [NcColors.night, NcColors.duskPurple, NcColors.hotMagenta, NcColors.sunsetOrange],
          stops: [0, 0.45, 0.8, 1],
        ).createShader(Rect.fromLTWH(0, 0, w, hy)),
    );

    // Sole a strisce
    final r = math.min(w, h) * 0.24;
    final sunCenter = Offset(w * 0.5, hy - r * 0.35);
    final sunRect = Rect.fromCircle(center: sunCenter, radius: r);
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, w, hy));
    final sunPath = Path()..addOval(sunRect);
    // Strisce orizzontali che si allargano verso il basso.
    var y = sunCenter.dy;
    var gap = 2.0;
    final stripes = Path();
    while (y < sunRect.bottom) {
      stripes.addRect(Rect.fromLTWH(sunRect.left, y, sunRect.width, gap));
      y += gap + 7;
      gap += 2;
    }
    canvas.drawPath(
      Path.combine(PathOperation.difference, sunPath, stripes),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [NcColors.goldenHour, NcColors.sunsetOrange, NcColors.sunsetPink],
        ).createShader(sunRect),
    );
    canvas.drawCircle(
      sunCenter,
      r * 1.1,
      Paint()
        ..color = NcColors.sunsetPink.withValues(alpha: 0.25)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40),
    );
    canvas.restore();

    // Oceano
    final sea = Rect.fromLTWH(0, hy, w, h - hy);
    canvas.drawRect(
      sea,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [NcColors.deepSea, NcColors.dusk, NcColors.night],
        ).createShader(sea),
    );

    // Riflessi del sole sull'acqua
    final reflect = Paint()..color = NcColors.sunsetPink.withValues(alpha: 0.55);
    for (var i = 0; i < 9; i++) {
      final t = i / 9;
      final ry = hy + 6 + t * (h - hy) * 0.6;
      final rw = r * (1.6 - t) * (i.isEven ? 1 : 0.7);
      reflect.color = Color.lerp(NcColors.goldenHour, NcColors.sunsetPink, t)!.withValues(alpha: 0.6 * (1 - t));
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.5, ry), width: rw, height: 3), const Radius.circular(2)),
        reflect,
      );
    }

    // Linea dell'orizzonte, sottile e calda
    canvas.drawLine(
      Offset(0, hy),
      Offset(w, hy),
      Paint()
        ..color = NcColors.goldenHour.withValues(alpha: 0.35)
        ..strokeWidth = 1,
    );

    if (palms) {
      _palm(canvas, Offset(w * 0.08, h), h * 0.55, 0.18);
      _palm(canvas, Offset(w * 0.2, h), h * 0.4, -0.05);
      _palm(canvas, Offset(w * 0.9, h), h * 0.6, -0.2);
    }
  }

  void _palm(Canvas canvas, Offset base, double height, double lean) {
    final paint = Paint()..color = const Color(0xFF07040E);
    final top = base + Offset(height * lean * 1.8, -height);
    final ctrl = base + Offset(height * lean * 0.2, -height * 0.55);

    // Tronco: due curve parallele che si assottigliano
    final trunk = Path()
      ..moveTo(base.dx - 9, base.dy)
      ..quadraticBezierTo(ctrl.dx - 6, ctrl.dy, top.dx - 3, top.dy)
      ..lineTo(top.dx + 3, top.dy)
      ..quadraticBezierTo(ctrl.dx + 6, ctrl.dy, base.dx + 9, base.dy)
      ..close();
    canvas.drawPath(trunk, paint);

    // Fronde
    final len = height * 0.38;
    for (final a in [-2.9, -2.4, -1.9, -1.25, -0.7, -0.25, 0.2]) {
      final tip = top + Offset(math.cos(a) * len, math.sin(a) * len * 0.55 + len * 0.35);
      final mid = top + Offset(math.cos(a) * len * 0.5, math.sin(a) * len * 0.5 - len * 0.05);
      final n = Offset(-math.sin(a), math.cos(a)) * (len * 0.09);
      final leaf = Path()
        ..moveTo(top.dx, top.dy)
        ..quadraticBezierTo(mid.dx + n.dx, mid.dy + n.dy, tip.dx, tip.dy)
        ..quadraticBezierTo(mid.dx - n.dx, mid.dy - n.dy, top.dx, top.dy)
        ..close();
      canvas.drawPath(leaf, paint);
    }
  }

  @override
  bool shouldRepaint(_SunsetPainter old) => old.horizon != horizon || old.palms != palms;
}
