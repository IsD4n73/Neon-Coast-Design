import 'package:flutter/material.dart';

import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';
import 'nc_brand.dart';
import 'nc_button.dart';

/// Segnaposto di caricamento con un riflesso che scorre.
/// [width] null = tutta la larghezza disponibile.
class NcSkeleton extends StatefulWidget {
  const NcSkeleton({super.key, this.width, this.height = 14});

  /// Riga di testo finta; l'ultima riga di un paragrafo di solito è più corta.
  const NcSkeleton.line({super.key, this.width}) : height = 12;

  /// Blocco quadrato (avatar, icona, miniatura).
  const NcSkeleton.square({super.key, double size = 44})
      : width = size,
        height = size;

  final double? width;
  final double height;

  @override
  State<NcSkeleton> createState() => _NcSkeletonState();
}

class _NcSkeletonState extends State<NcSkeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final base = nc.raised;
    final shine = Color.alphaBlend(Colors.white.withValues(alpha: 0.06), base);
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, _) {
          // Il riflesso va da -1 a +2 così entra ed esce dal blocco.
          final x = -1.0 + 3.0 * _c.value;
          return Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              borderRadius: NcRadii.smAll,
              gradient: LinearGradient(
                begin: Alignment(x - 1, 0),
                end: Alignment(x + 1, 0),
                colors: [base, shine, base],
                stops: const [0.25, 0.5, 0.75],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Scheletro pronto per una riga di lista: quadrato + due righe di testo.
class NcSkeletonTile extends StatelessWidget {
  const NcSkeletonTile({super.key, this.avatarSize = 40});

  /// Lato del quadrato a sinistra.
  final double avatarSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: NcSpacing.sm),
      child: Row(
        children: [
          NcSkeleton.square(size: avatarSize),
          const SizedBox(width: NcSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const FractionallySizedBox(widthFactor: 0.55, child: NcSkeleton(height: 14)),
                const SizedBox(height: NcSpacing.sm),
                const FractionallySizedBox(widthFactor: 0.35, child: NcSkeleton.line()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Stato vuoto: segno grafico, titolo condensato, spiegazione e azione.
class NcEmptyState extends StatelessWidget {
  const NcEmptyState({
    super.key,
    required this.title,
    this.message,
    this.icon,
    this.actionLabel,
    this.onAction,
    this.compact = false,
  });

  final String title;
  final String? message;

  /// Senza icona mostra il rombo dorato del marchio.
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: compact ? NcSpacing.lg : NcSpacing.xxxl, horizontal: NcSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: compact ? 52 : 68,
            height: compact ? 52 : 68,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: nc.raised,
              borderRadius: NcRadii.smAll,
              border: Border.all(color: nc.line),
            ),
            child: icon == null
                ? NcDiamond(size: compact ? 14 : 18)
                : Icon(icon, size: compact ? 24 : 30, color: NcColors.textMuted),
          ),
          SizedBox(height: compact ? NcSpacing.md : NcSpacing.lg),
          Text(
            title.toUpperCase(),
            textAlign: TextAlign.center,
            style: nc.typography.title.copyWith(fontSize: compact ? 20 : 26),
          ),
          if (message != null) ...[
            const SizedBox(height: NcSpacing.sm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Text(message!, textAlign: TextAlign.center, style: nc.typography.body),
            ),
          ],
          if (actionLabel != null) ...[
            SizedBox(height: compact ? NcSpacing.md : NcSpacing.xl),
            NcButton(label: actionLabel!, onPressed: onAction, size: compact ? NcButtonSize.small : NcButtonSize.medium),
          ],
        ],
      ),
    );
  }
}
