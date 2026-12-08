import 'package:flutter/material.dart';

import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Campo di testo squadrato: fondo scuro, bordo che diventa primario al focus,
/// testo d'aiuto o d'errore sotto.
class NcTextField extends StatefulWidget {
  const NcTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.helperText,
    this.icon,
    this.obscure = false,
    this.errorText,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final String? helperText;
  final IconData? icon;
  final bool obscure;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;
  final bool autofocus;

  @override
  State<NcTextField> createState() => _NcTextFieldState();
}

class _NcTextFieldState extends State<NcTextField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final hasError = widget.errorText != null;
    final focused = _focus.hasFocus;
    final accent = hasError ? NcColors.danger : nc.primary;
    final active = focused || hasError;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(widget.label!.toUpperCase(), style: nc.typography.label.copyWith(
            fontSize: 12,
            color: hasError ? NcColors.danger : NcColors.textMuted,
          )),
          const SizedBox(height: NcSpacing.sm),
        ],
        AnimatedContainer(
          duration: NcMotion.fast,
          decoration: BoxDecoration(
            color: nc.raised,
            borderRadius: NcRadii.smAll,
            border: Border.all(color: active ? accent : nc.line, width: active ? 2 : 1),
            boxShadow: focused ? NcShadows.glow(accent, intensity: 0.5 * nc.glowIntensity) : const [],
          ),
          child: TextField(
            controller: widget.controller,
            focusNode: _focus,
            autofocus: widget.autofocus,
            obscureText: widget.obscure,
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmitted,
            keyboardType: widget.keyboardType,
            cursorColor: accent,
            style: nc.typography.body.copyWith(color: NcColors.text, fontSize: 15),
            decoration: InputDecoration(
              isDense: true,
              hintText: widget.hint,
              hintStyle: nc.typography.body.copyWith(color: NcColors.textFaint, fontSize: 15),
              prefixIcon: widget.icon == null
                  ? null
                  : Icon(widget.icon, color: focused ? accent : NcColors.textFaint, size: 19),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: NcSpacing.lg - (active ? 1 : 0),
                vertical: NcSpacing.lg - (active ? 1 : 0),
              ),
            ),
          ),
        ),
        if (hasError || widget.helperText != null) ...[
          const SizedBox(height: NcSpacing.sm),
          Text(
            widget.errorText ?? widget.helperText!,
            style: nc.typography.caption.copyWith(color: hasError ? NcColors.danger : NcColors.textMuted),
          ),
        ],
      ],
    );
  }
}
