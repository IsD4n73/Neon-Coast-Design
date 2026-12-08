import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Cursore squadrato: traccia piatta, riempimento primario, maniglia a rombo.
/// Si trascina, si tocca e si regola con le frecce della tastiera.
class NcSlider extends StatefulWidget {
  const NcSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 1,
    this.divisions,
    this.label,
    this.valueLabel,
    this.onChangeEnd,
  });

  final double value;
  final ValueChanged<double>? onChanged;
  /// Chiamato a fine trascinamento o tocco, con il valore finale.
  final ValueChanged<double>? onChangeEnd;
  final double min;
  final double max;

  /// Numero di scatti; null = continuo.
  final int? divisions;
  final String? label;

  /// Testo del valore mostrato a destra dell'etichetta; null = percentuale.
  final String Function(double value)? valueLabel;

  @override
  State<NcSlider> createState() => _NcSliderState();
}

class _NcSliderState extends State<NcSlider> {
  final _focus = FocusNode();
  bool _dragging = false;
  bool _hover = false;

  bool get _enabled => widget.onChanged != null;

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

  double get _t => ((widget.value - widget.min) / (widget.max - widget.min)).clamp(0.0, 1.0);

  double _snap(double v) {
    v = v.clamp(widget.min, widget.max);
    final d = widget.divisions;
    if (d == null || d <= 0) return v;
    final step = (widget.max - widget.min) / d;
    return widget.min + ((v - widget.min) / step).round() * step;
  }

  void _setFromDx(double dx, double width) {
    final t = (dx / width).clamp(0.0, 1.0);
    final v = _snap(widget.min + t * (widget.max - widget.min));
    if (v != widget.value) widget.onChanged?.call(v);
  }

  double _stepped(int dir) {
    final d = widget.divisions;
    final step = d != null && d > 0 ? (widget.max - widget.min) / d : (widget.max - widget.min) / 20;
    return _snap(widget.value + dir * step);
  }

  void _nudge(int dir) {
    final v = _stepped(dir);
    widget.onChanged?.call(v);
    widget.onChangeEnd?.call(v);
  }

  String _display(double v) =>
      widget.valueLabel?.call(v) ?? '${(((v - widget.min) / (widget.max - widget.min)).clamp(0.0, 1.0) * 100).round()}%';

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    const thumb = 16.0;
    final active = _dragging || _focus.hasFocus || _hover;

    final slider = LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth - thumb;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: _enabled
              ? (d) {
                  _focus.requestFocus();
                  _setFromDx(d.localPosition.dx - thumb / 2, w);
                }
              : null,
          onTapUp: _enabled ? (_) => widget.onChangeEnd?.call(widget.value) : null,
          onHorizontalDragStart: _enabled
              ? (d) {
                  _focus.requestFocus();
                  setState(() => _dragging = true);
                  _setFromDx(d.localPosition.dx - thumb / 2, w);
                }
              : null,
          onHorizontalDragUpdate: _enabled ? (d) => _setFromDx(d.localPosition.dx - thumb / 2, w) : null,
          onHorizontalDragEnd: _enabled
              ? (_) {
                  setState(() => _dragging = false);
                  widget.onChangeEnd?.call(widget.value);
                }
              : null,
          child: SizedBox(
            height: 32,
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                // Traccia
                Positioned(
                  left: thumb / 2,
                  right: thumb / 2,
                  child: Container(height: 4, color: nc.raised),
                ),
                // Scatti
                if (widget.divisions != null && widget.divisions! <= 20)
                  for (var i = 0; i <= widget.divisions!; i++)
                    Positioned(
                      left: thumb / 2 + w * i / widget.divisions! - 1,
                      child: Container(width: 2, height: 8, color: i / widget.divisions! <= _t ? nc.primary : nc.line),
                    ),
                // Riempimento
                Positioned(
                  left: thumb / 2,
                  width: w * _t,
                  child: Container(height: 4, color: nc.primary),
                ),
                // Maniglia a rombo
                Positioned(
                  left: w * _t,
                  child: AnimatedScale(
                    scale: active ? 1.15 : 1,
                    duration: NcMotion.fast,
                    child: SizedBox.square(
                      dimension: thumb,
                      child: Transform.rotate(
                        angle: 0.785398,
                        child: Container(
                          margin: const EdgeInsets.all(2.5),
                          decoration: BoxDecoration(
                            color: NcColors.text,
                            border: Border.all(color: nc.primary, width: 2.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    return Semantics(
      slider: true,
      label: widget.label,
      value: _display(widget.value),
      increasedValue: _display(_stepped(1)),
      decreasedValue: _display(_stepped(-1)),
      enabled: _enabled,
      onIncrease: _enabled ? () => _nudge(1) : null,
      onDecrease: _enabled ? () => _nudge(-1) : null,
      child: Opacity(
        opacity: _enabled ? 1 : 0.45,
        child: Focus(
          focusNode: _focus,
          canRequestFocus: _enabled,
          onKeyEvent: (node, e) {
            if (e is! KeyDownEvent && e is! KeyRepeatEvent) return KeyEventResult.ignored;
            if (e.logicalKey == LogicalKeyboardKey.arrowRight || e.logicalKey == LogicalKeyboardKey.arrowUp) {
              _nudge(1);
              return KeyEventResult.handled;
            }
            if (e.logicalKey == LogicalKeyboardKey.arrowLeft || e.logicalKey == LogicalKeyboardKey.arrowDown) {
              _nudge(-1);
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: MouseRegion(
            cursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
            onEnter: (_) => setState(() => _hover = true),
            onExit: (_) => setState(() => _hover = false),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.label != null)
                  Row(
                    children: [
                      Expanded(
                        child: Text(widget.label!.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
                      ),
                      Text(_display(widget.value), style: nc.typography.label.copyWith(fontSize: 13, color: nc.primary)),
                    ],
                  ),
                slider,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Quantità con − e +: tre blocchi squadrati affiancati.
class NcStepper extends StatelessWidget {
  const NcStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 99,
    this.step = 1,
    this.label,
    this.format,
  });

  final int value;
  final ValueChanged<int>? onChanged;
  final int min;
  final int max;
  final int step;
  final String? label;
  final String Function(int value)? format;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final canDec = onChanged != null && value > min;
    final canInc = onChanged != null && value < max;

    Widget button(IconData icon, String tip, bool enabled, int delta) => _StepButton(
          icon: icon,
          tooltip: tip,
          onTap: enabled ? () => onChanged!((value + delta).clamp(min, max)) : null,
        );

    return Semantics(
      label: label,
      value: format?.call(value) ?? '$value',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (label != null) ...[
            Text(label!.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
            const SizedBox(height: NcSpacing.sm),
          ],
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: nc.raised,
              borderRadius: NcRadii.smAll,
              border: Border.all(color: nc.line),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                button(Icons.remove_rounded, context.ncStrings.decrease, canDec, -step),
                Container(width: 1, color: nc.line),
                ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 56),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: NcSpacing.md),
                    child: Center(
                      child: Text(
                        format?.call(value) ?? '$value',
                        style: nc.typography.title.copyWith(fontSize: 22, fontFeatures: const [FontFeature.tabularFigures()]),
                      ),
                    ),
                  ),
                ),
                Container(width: 1, color: nc.line),
                button(Icons.add_rounded, context.ncStrings.increase, canInc, step),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatefulWidget {
  const _StepButton({required this.icon, required this.tooltip, required this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  State<_StepButton> createState() => _StepButtonState();
}

class _StepButtonState extends State<_StepButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final enabled = widget.onTap != null;
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Container(
            width: 44,
            color: _hover && enabled ? nc.panelHoverColor : Colors.transparent,
            child: Icon(widget.icon, size: 20, color: enabled ? nc.primary : NcColors.textFaint),
          ),
        ),
      ),
    );
  }
}

extension on NcTheme {
  Color get panelHoverColor => Color.alphaBlend(Colors.white.withValues(alpha: 0.05), raised);
}

/// Scelta tra 2–4 opzioni: blocco pieno primario che scorre sotto
/// l'opzione attiva.
class NcSegmented<T> extends StatelessWidget {
  const NcSegmented({
    super.key,
    required this.segments,
    required this.value,
    required this.onChanged,
    this.expand = false,
    this.segmentWidth = 96,
  });

  /// Larghezza di ciascun segmento quando [expand] è false.
  final double segmentWidth;

  /// Coppie valore → etichetta, nell'ordine di visualizzazione.
  final List<(T, String)> segments;
  final T value;
  final ValueChanged<T>? onChanged;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final index = segments.indexWhere((s) => s.$1 == value);
    final n = segments.length;

    final row = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      children: [
        for (var i = 0; i < n; i++)
          Expanded(
            flex: 1,
            child: Semantics(
              selected: i == index,
              button: true,
              child: MouseRegion(
                cursor: onChanged == null ? SystemMouseCursors.basic : SystemMouseCursors.click,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onChanged == null ? null : () => onChanged!(segments[i].$1),
                  child: Center(
                    child: AnimatedDefaultTextStyle(
                      duration: NcMotion.fast,
                      style: nc.typography.label.copyWith(
                        fontSize: 14,
                        letterSpacing: 1.1,
                        color: i == index ? nc.onPrimary : NcColors.textMuted,
                      ),
                      child: Text(segments[i].$2.toUpperCase(), maxLines: 1, overflow: TextOverflow.fade, softWrap: false),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );

    final content = Container(
      height: 40,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: nc.raised,
        borderRadius: NcRadii.smAll,
        border: Border.all(color: nc.line),
      ),
      child: Stack(
        children: [
          if (index >= 0)
            AnimatedAlign(
              duration: NcMotion.normal,
              curve: NcMotion.smooth,
              alignment: Alignment(n == 1 ? 0 : -1 + 2 * index / (n - 1), 0),
              child: FractionallySizedBox(
                widthFactor: 1 / n,
                heightFactor: 1,
                child: Container(
                  decoration: BoxDecoration(color: nc.primary, borderRadius: const BorderRadius.all(Radius.circular(1))),
                ),
              ),
            ),
          Positioned.fill(child: row),
        ],
      ),
    );

    if (expand) return content;
    // Segmenti di larghezza uguale: il blocco scorre di passi regolari.
    return SizedBox(width: segmentWidth * n + 8, child: content);
  }
}
