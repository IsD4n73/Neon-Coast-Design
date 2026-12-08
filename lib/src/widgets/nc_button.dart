import 'package:flutter/material.dart';

import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

enum NcButtonVariant {
  /// Pieno col colore primario, testo scuro.
  primary,

  /// Pannello scuro con bordo sottile (es. "Continua con Google").
  secondary,

  /// Solo bordo primario.
  outline,

  /// Solo testo.
  ghost,

  /// Pieno rosso.
  danger,

  /// Pieno col gradiente tramonto del tema.
  gradient,
}

enum NcButtonSize { small, medium, large }

/// Bottone piatto e squadrato con testo condensato maiuscolo.
/// Al passaggio del mouse si schiarisce, alla pressione si scurisce.
class NcButton extends StatefulWidget {
  const NcButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.leading,
    this.variant = NcButtonVariant.primary,
    this.size = NcButtonSize.medium,
    this.expand = false,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  /// Widget libero prima del testo (es. un logo). Ha la precedenza su [icon].
  final Widget? leading;
  final NcButtonVariant variant;
  /// Altezza e corpo del testo: small, medium o large.
  final NcButtonSize size;
  final bool expand;
  final bool loading;

  @override
  State<NcButton> createState() => _NcButtonState();
}

class _NcButtonState extends State<NcButton> {
  bool _pressed = false;
  bool _hover = false;

  bool get _enabled => widget.onPressed != null && !widget.loading;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final (double h, double padX, double font) = switch (widget.size) {
      NcButtonSize.small => (34.0, NcSpacing.md, 14.0),
      NcButtonSize.medium => (46.0, NcSpacing.xl, 17.0),
      NcButtonSize.large => (54.0, NcSpacing.xxl, 19.0),
    };

    Gradient? gradient;
    Color? fill;
    Color fg;
    Border? border;
    Color glowColor = nc.primary;

    switch (widget.variant) {
      case NcButtonVariant.primary:
        fill = nc.primary;
        fg = nc.onPrimary;
      case NcButtonVariant.secondary:
        fill = nc.raised;
        fg = NcColors.text;
        border = Border.all(color: nc.line);
        glowColor = nc.secondary;
      case NcButtonVariant.outline:
        border = Border.all(color: nc.primary, width: 1.5);
        fg = nc.primary;
      case NcButtonVariant.ghost:
        fg = _hover ? NcColors.text : NcColors.textMuted;
        glowColor = Colors.transparent;
      case NcButtonVariant.danger:
        fill = NcColors.danger;
        fg = NcColors.white;
        glowColor = NcColors.danger;
      case NcButtonVariant.gradient:
        gradient = nc.primaryGradient;
        fg = NcColors.white;
    }

    // Velo per hover/pressione: schiarisce o scurisce qualsiasi riempimento.
    final Color overlay = !_enabled
        ? Colors.transparent
        : _pressed
            ? Colors.black.withValues(alpha: 0.18)
            : _hover
                ? Colors.white.withValues(alpha: widget.variant == NcButtonVariant.ghost ? 0.04 : 0.08)
                : Colors.transparent;

    final glow = _enabled && (_hover || _pressed) && nc.glowIntensity > 0 && widget.variant != NcButtonVariant.ghost;

    final lead = widget.loading
        ? SizedBox.square(dimension: font, child: CircularProgressIndicator(strokeWidth: 2, color: fg))
        : widget.leading ?? (widget.icon != null ? Icon(widget.icon, size: font + 3, color: fg) : null);

    final content = Row(
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (lead != null) ...[lead, const SizedBox(width: NcSpacing.sm + 2)],
        Flexible(
          child: Text(
            widget.label.toUpperCase(),
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: nc.typography.button.copyWith(fontSize: font, color: fg),
          ),
        ),
      ],
    );

    return Semantics(
      button: true,
      enabled: _enabled,
      label: widget.label,
      child: MouseRegion(
        cursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
          onTapCancel: () => setState(() => _pressed = false),
          onTapUp: _enabled ? (_) => setState(() => _pressed = false) : null,
          onTap: _enabled ? widget.onPressed : null,
          child: AnimatedScale(
            scale: _pressed ? 0.98 : 1,
            duration: NcMotion.fast,
            curve: NcMotion.smooth,
            child: AnimatedOpacity(
              opacity: widget.onPressed == null ? 0.45 : 1,
              duration: NcMotion.normal,
              child: AnimatedContainer(
                duration: NcMotion.fast,
                height: h,
                padding: EdgeInsets.symmetric(horizontal: padX),
                decoration: BoxDecoration(
                  gradient: gradient,
                  color: fill,
                  border: border,
                  borderRadius: NcRadii.smAll,
                  boxShadow: glow ? NcShadows.glow(glowColor, intensity: nc.glowIntensity) : const [],
                ),
                foregroundDecoration: BoxDecoration(color: overlay, borderRadius: NcRadii.smAll),
                child: content,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
