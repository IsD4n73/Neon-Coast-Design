import 'package:flutter/material.dart';

import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Schede orizzontali: testo condensato maiuscolo, linea primaria sotto
/// la scheda attiva. Con molte schede scorre orizzontalmente.
class NcTabs extends StatelessWidget {
  const NcTabs({super.key, required this.tabs, required this.selected, required this.onChanged, this.expand = false});

  /// Etichette delle schede.
  final List<String> tabs;
  final int selected;
  final ValueChanged<int> onChanged;

  /// Se true le schede si dividono la larghezza disponibile.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    Widget tab(int i) {
      final active = i == selected;
      return Semantics(
        selected: active,
        button: true,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: NcMotion.fast,
              padding: const EdgeInsets.symmetric(horizontal: NcSpacing.lg, vertical: NcSpacing.md),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: active ? nc.primary : Colors.transparent, width: 3)),
              ),
              alignment: Alignment.center,
              child: Text(
                tabs[i].toUpperCase(),
                style: nc.typography.label.copyWith(
                  fontSize: 15,
                  letterSpacing: 1.2,
                  color: active ? NcColors.text : NcColors.textFaint,
                ),
              ),
            ),
          ),
        ),
      );
    }

    final row = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      children: [
        for (var i = 0; i < tabs.length; i++) expand ? Expanded(child: tab(i)) : tab(i),
      ],
    );

    return DecoratedBox(
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: nc.line))),
      child: expand ? row : SingleChildScrollView(scrollDirection: Axis.horizontal, child: row),
    );
  }
}

/// Riga cliccabile con controllo a sinistra ed etichetta a destra.
class _LabeledControl extends StatefulWidget {
  const _LabeledControl({required this.control, required this.onTap, this.label, this.description, this.enabled = true});

  final Widget Function(bool hover) control;
  final VoidCallback onTap;
  final String? label;
  final String? description;
  final bool enabled;

  @override
  State<_LabeledControl> createState() => _LabeledControlState();
}

class _LabeledControlState extends State<_LabeledControl> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Opacity(
      opacity: widget.enabled ? 1 : 0.45,
      child: MouseRegion(
        cursor: widget.enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.enabled ? widget.onTap : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: NcSpacing.xs + 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: widget.description == null ? CrossAxisAlignment.center : CrossAxisAlignment.start,
              children: [
                widget.control(_hover && widget.enabled),
                if (widget.label != null) ...[
                  const SizedBox(width: NcSpacing.md),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(widget.label!, style: nc.typography.body.copyWith(color: NcColors.text, fontSize: 15, height: 1.25)),
                        if (widget.description != null)
                          Text(widget.description!, style: nc.typography.caption.copyWith(color: NcColors.textMuted)),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Casella di spunta squadrata.
class NcCheckbox extends StatelessWidget {
  const NcCheckbox({super.key, required this.value, required this.onChanged, this.label, this.description});

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Semantics(
      checked: value,
      label: label,
      child: _LabeledControl(
        label: label,
        description: description,
        enabled: onChanged != null,
        onTap: () => onChanged?.call(!value),
        control: (hover) => AnimatedContainer(
          duration: NcMotion.fast,
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: value ? nc.primary : nc.raised,
            borderRadius: NcRadii.smAll,
            border: Border.all(color: value ? nc.primary : (hover ? NcColors.textMuted : nc.line), width: 1.5),
          ),
          child: value ? Icon(Icons.check_rounded, size: 16, color: nc.onPrimary) : null,
        ),
      ),
    );
  }
}

/// Scelta esclusiva. Il segno è un rombo, coerente con il marchio.
class NcRadio<T> extends StatelessWidget {
  const NcRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.label,
    this.description,
  });

  final T value;
  /// Valore attualmente scelto nel gruppo: questo radio è attivo se coincide con value.
  final T? groupValue;
  final ValueChanged<T>? onChanged;
  final String? label;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final selected = value == groupValue;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      label: label,
      child: _LabeledControl(
        label: label,
        description: description,
        enabled: onChanged != null,
        onTap: () => onChanged?.call(value),
        control: (hover) => SizedBox.square(
          dimension: 22,
          child: Center(
            child: Transform.rotate(
              angle: 0.785398,
              child: AnimatedContainer(
                duration: NcMotion.fast,
                width: 15,
                height: 15,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: nc.raised,
                  border: Border.all(color: selected ? nc.primary : (hover ? NcColors.textMuted : nc.line), width: 1.5),
                ),
                child: AnimatedContainer(
                  duration: NcMotion.fast,
                  width: selected ? 7 : 0,
                  height: selected ? 7 : 0,
                  color: nc.primary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
