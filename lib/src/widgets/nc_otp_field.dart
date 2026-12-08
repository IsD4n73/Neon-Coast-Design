import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Caselle per un codice di conferma (OTP). Un unico campo invisibile riceve
/// l'input, così incolla, cancella e tastiera numerica funzionano normalmente.
class NcOtpField extends StatefulWidget {
  const NcOtpField({
    super.key,
    this.length = 6,
    this.onChanged,
    this.onCompleted,
    this.errorText,
    this.autofocus = false,
    this.controller,
    this.boxSize = 48,
  });

  final int length;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final String? errorText;
  final bool autofocus;
  final TextEditingController? controller;
  final double boxSize;

  @override
  State<NcOtpField> createState() => _NcOtpFieldState();
}

class _NcOtpFieldState extends State<NcOtpField> {
  late final TextEditingController _controller = widget.controller ?? TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
    _controller.addListener(_onText);
  }

  void _onText() {
    setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onText);
    if (widget.controller == null) _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final text = _controller.text;
    final hasError = widget.errorText != null;
    final focused = _focus.hasFocus;

    final boxes = LayoutBuilder(builder: (context, box) {
      // Le caselle si restringono se lo spazio non basta (schermi stretti).
      const gap = NcSpacing.sm;
      final natural = widget.boxSize * 0.86;
      final fit = (box.maxWidth - gap * (widget.length - 1)) / widget.length;
      final w = fit.isFinite ? fit.clamp(24.0, natural) : natural;
      final h = widget.boxSize * (w / natural);
      return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.length, (i) {
        final char = i < text.length ? text[i] : '';
        final isCurrent = focused && (i == text.length || (text.length == widget.length && i == widget.length - 1));
        final borderColor = hasError
            ? NcColors.danger
            : isCurrent
                ? nc.primary
                : char.isNotEmpty
                    ? NcColors.textFaint
                    : nc.line;
        return Padding(
          padding: EdgeInsets.only(right: i == widget.length - 1 ? 0 : gap),
          child: AnimatedContainer(
            duration: NcMotion.fast,
            width: w,
            height: h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: nc.raised,
              borderRadius: NcRadii.smAll,
              border: Border.all(color: borderColor, width: isCurrent || hasError ? 2 : 1),
            ),
            child: Text(
              char,
              style: nc.typography.title.copyWith(fontSize: h * 0.5, color: NcColors.text),
            ),
          ),
        );
      }),
    );
    });

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => _focus.requestFocus(),
          child: MouseRegion(
            cursor: SystemMouseCursors.text,
            child: Stack(
              alignment: Alignment.center,
              children: [
                boxes,
                // Campo reale, invisibile, steso sopra le caselle.
                Positioned.fill(
                  child: Opacity(
                    opacity: 0,
                    child: TextField(
                      controller: _controller,
                      focusNode: _focus,
                      autofocus: widget.autofocus,
                      keyboardType: TextInputType.number,
                      autofillHints: const [AutofillHints.oneTimeCode],
                      showCursor: false,
                      enableInteractiveSelection: false,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(widget.length),
                      ],
                      decoration: const InputDecoration(border: InputBorder.none, counterText: ''),
                      onChanged: (v) {
                        widget.onChanged?.call(v);
                        if (v.length == widget.length) widget.onCompleted?.call(v);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: NcSpacing.sm),
          Text(widget.errorText!, style: nc.typography.caption.copyWith(color: NcColors.danger)),
        ],
      ],
    );
  }
}
