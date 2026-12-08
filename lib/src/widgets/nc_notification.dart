import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Notifica in stile "smartphone in-game": icona app, mittente, messaggio.
class NcNotification extends StatelessWidget {
  const NcNotification({
    super.key,
    required this.title,
    required this.message,
    this.app,
    this.icon = Icons.chat_bubble_rounded,
    this.color,
    this.time,
    this.onTap,
    this.accentTop = true,
    this.accentColor,
  });

  final String title;
  final String message;
  final String? app;
  final IconData icon;
  final Color? color;
  final String? time;
  final VoidCallback? onTap;

  /// Barra colorata in alto, come in NcCard.
  final bool accentTop;

  /// Colore della barra; di default il primario del tema.
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final c = color ?? nc.secondary;
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: NcRadii.smAll,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Stack(
            children: [
              Container(
                padding: EdgeInsets.fromLTRB(
                  NcSpacing.md,
                  NcSpacing.md + (accentTop ? 3 : 0),
                  NcSpacing.md,
                  NcSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: nc.surface.withValues(alpha: 0.94),
                  borderRadius: NcRadii.smAll,
                  border: Border.all(color: nc.line),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: c,
                        borderRadius: NcRadii.smAll,
                        boxShadow: NcShadows.glow(
                          c,
                          intensity: 0.4 * nc.glowIntensity,
                        ),
                      ),
                      child: Icon(icon, color: NcColors.night, size: 22),
                    ),
                    const SizedBox(width: NcSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                (app ?? context.ncStrings.notificationApp).toUpperCase(),
                                style: nc.typography.label.copyWith(
                                  fontSize: 12,
                                  letterSpacing: 1.2,
                                  color: c,
                                ),
                              ),
                              const Spacer(),
                              Text(time ?? context.ncStrings.notificationNow, style: nc.typography.caption),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            title,
                            style: nc.typography.subtitle.copyWith(
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            message,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: nc.typography.body.copyWith(fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (accentTop)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 3,
                  child: ColoredBox(color: accentColor ?? nc.primary),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Mostra una [NcNotification] che scivola dall'alto e si chiude da sola.
abstract final class NcToast {
  static void show(
    BuildContext context, {
    required String title,
    required String message,
    String? app,
    IconData icon = Icons.chat_bubble_rounded,
    Color? color,
    Color? accentColor,
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = Overlay.of(context, rootOverlay: true);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _ToastHost(
        duration: duration,
        onDone: () => entry.remove(),
        child: NcNotification(
          title: title,
          message: message,
          app: app,
          icon: icon,
          color: color,
          accentColor: accentColor,
        ),
      ),
    );
    overlay.insert(entry);
  }
}

class _ToastHost extends StatefulWidget {
  const _ToastHost({
    required this.child,
    required this.duration,
    required this.onDone,
  });
  final Widget child;
  final Duration duration;
  final VoidCallback onDone;

  @override
  State<_ToastHost> createState() => _ToastHostState();
}

class _ToastHostState extends State<_ToastHost>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: NcMotion.slow,
  );
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _c.forward();
    _timer = Timer(widget.duration, _dismiss);
  }

  Future<void> _dismiss() async {
    _timer?.cancel();
    if (!mounted) return;
    await _c.reverse();
    widget.onDone();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final anim = CurvedAnimation(
      parent: _c,
      curve: NcMotion.snappy,
      reverseCurve: Curves.easeIn,
    );
    return Positioned(
      top: MediaQuery.paddingOf(context).top + NcSpacing.md,
      left: NcSpacing.lg,
      right: NcSpacing.lg,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0, -1.6),
              end: Offset.zero,
            ).animate(anim),
            child: FadeTransition(
              opacity: _c,
              child: Material(
                type: MaterialType.transparency,
                child: GestureDetector(onTap: _dismiss, child: widget.child),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
