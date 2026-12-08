import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Rombo pieno, l'elemento grafico distintivo del sistema.
class NcDiamond extends StatelessWidget {
  const NcDiamond({super.key, this.size = 10, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size * 1.42,
      child: Center(
        child: Transform.rotate(
          angle: 0.785398, // 45°
          child: Container(width: size, height: size, color: color ?? context.nc.accent),
        ),
      ),
    );
  }
}

/// Marchio/kicker: rombo dorato + etichetta maiuscola nel colore primario.
class NcBrandMark extends StatelessWidget {
  const NcBrandMark({super.key, required this.label, this.size = 14, this.color, this.diamondColor});

  final String label;
  final double size;
  final Color? color;
  /// Colore del rombo; default l'accento del tema (oro).
  final Color? diamondColor;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        NcDiamond(size: size * 0.6, color: diamondColor),
        SizedBox(width: size * 0.5),
        Text(
          label.toUpperCase(),
          style: nc.typography.label.copyWith(fontSize: size, letterSpacing: size * 0.14, color: color ?? nc.primary),
        ),
      ],
    );
  }
}

/// Selettore testuale tra poche opzioni: "Telefono / Email".
/// L'opzione attiva è chiara e in grassetto, le altre attenuate.
class NcTextToggle extends StatelessWidget {
  const NcTextToggle({super.key, required this.options, required this.selected, required this.onChanged, this.separator = '/'});

  final List<String> options;
  final int selected;
  final ValueChanged<int> onChanged;
  final String separator;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final children = <Widget>[];
    for (var i = 0; i < options.length; i++) {
      if (i > 0) {
        children.add(Padding(
          padding: const EdgeInsets.symmetric(horizontal: NcSpacing.sm),
          child: Text(separator, style: nc.typography.body.copyWith(color: NcColors.textFaint)),
        ));
      }
      final active = i == selected;
      children.add(Semantics(
        selected: active,
        button: true,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => onChanged(i),
            child: AnimatedDefaultTextStyle(
              duration: NcMotion.fast,
              style: nc.typography.body.copyWith(
                fontSize: 15,
                color: active ? NcColors.text : NcColors.textFaint,
                fontWeight: active ? FontWeight.w700 : FontWeight.w400,
              ),
              child: Text(options[i]),
            ),
          ),
        ),
      ));
    }
    return Row(mainAxisSize: MainAxisSize.min, children: children);
  }
}

/// Un pezzo di [NcRichText]: testo normale o link sottolineato.
class NcSpan {
  const NcSpan(this.text) : onTap = null;
  const NcSpan.link(this.text, this.onTap);

  final String text;
  final VoidCallback? onTap;
}

/// Paragrafo piccolo con link sottolineati in linea
/// (es. "Accetti i nostri Termini e la Privacy Policy").
class NcRichText extends StatefulWidget {
  const NcRichText(this.spans, {super.key, this.textAlign = TextAlign.center, this.style});

  final List<NcSpan> spans;
  final TextAlign textAlign;
  final TextStyle? style;

  @override
  State<NcRichText> createState() => _NcRichTextState();
}

class _NcRichTextState extends State<NcRichText> {
  final _recognizers = <TapGestureRecognizer>[];

  @override
  void dispose() {
    for (final r in _recognizers) {
      r.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    for (final r in _recognizers) {
      r.dispose();
    }
    _recognizers.clear();

    final base = widget.style ?? context.nc.typography.caption.copyWith(color: NcColors.textMuted);
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          for (final s in widget.spans)
            if (s.onTap == null)
              TextSpan(text: s.text)
            else
              TextSpan(
                text: s.text,
                mouseCursor: SystemMouseCursors.click,
                recognizer: (TapGestureRecognizer()..onTap = s.onTap).also(_recognizers.add),
                style: base.copyWith(
                  color: NcColors.text,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                  decorationColor: NcColors.text,
                ),
              ),
        ],
      ),
      textAlign: widget.textAlign,
    );
  }
}

extension<T> on T {
  T also(void Function(T) f) {
    f(this);
    return this;
  }
}

/// Divisore orizzontale con un'etichetta al centro (es. "OPPURE").
class NcDividerText extends StatelessWidget {
  const NcDividerText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final line = Expanded(child: Container(height: 1, color: nc.line));
    return Row(
      children: [
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: NcSpacing.md),
          child: Text(text.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textFaint)),
        ),
        line,
      ],
    );
  }
}

/// Link testuale isolato (es. "Torna alle app").
class NcLink extends StatefulWidget {
  const NcLink(this.text, {super.key, required this.onTap, this.underline = false});

  final String text;
  final VoidCallback onTap;
  final bool underline;

  @override
  State<NcLink> createState() => _NcLinkState();
}

class _NcLinkState extends State<NcLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final c = _hover ? NcColors.text : NcColors.textMuted;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.text,
          style: nc.typography.body.copyWith(
            color: c,
            decoration: widget.underline || _hover ? TextDecoration.underline : null,
            decorationColor: c,
          ),
        ),
      ),
    );
  }
}
