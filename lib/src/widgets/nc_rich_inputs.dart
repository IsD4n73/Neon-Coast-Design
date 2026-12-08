import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';
import 'nc_app_bar.dart';
import 'nc_brand.dart';
import 'nc_feedback.dart';

// ---------------------------------------------------------------------------
// Carosello
// ---------------------------------------------------------------------------

/// Scorre tra più pannelli: frecce ai lati, indicatore a rombi sotto,
/// riproduzione automatica opzionale (in pausa con il mouse sopra).
class NcCarousel extends StatefulWidget {
  const NcCarousel({
    super.key,
    required this.children,
    this.height = 220,
    this.viewportFraction = 1,
    this.autoPlay,
    this.loop = true,
    this.showArrows = true,
    this.onPageChanged,
  });

  /// Pannelli da scorrere.
  final List<Widget> children;
  final double height;

  /// < 1 mostra un pezzo dei pannelli vicini (es. 0.85).
  final double viewportFraction;

  /// Intervallo della riproduzione automatica; null = spenta.
  final Duration? autoPlay;
  /// Dopo l'ultimo pannello torna al primo (e viceversa).
  final bool loop;
  /// Mostra le frecce ai lati.
  final bool showArrows;
  /// Chiamato con l'indice del pannello visibile.
  final ValueChanged<int>? onPageChanged;

  @override
  State<NcCarousel> createState() => _NcCarouselState();
}

class _NcCarouselState extends State<NcCarousel> {
  late final PageController _pc = PageController(viewportFraction: widget.viewportFraction);
  Timer? _timer;
  int _index = 0;
  bool _hover = false;

  int get _count => widget.children.length;

  @override
  void initState() {
    super.initState();
    _restartTimer();
  }

  @override
  void didUpdateWidget(NcCarousel old) {
    super.didUpdateWidget(old);
    if (old.autoPlay != widget.autoPlay) _restartTimer();
  }

  void _restartTimer() {
    _timer?.cancel();
    if (widget.autoPlay == null || _count < 2) return;
    _timer = Timer.periodic(widget.autoPlay!, (_) {
      if (!_hover && mounted) _go(_index + 1);
    });
  }

  void _go(int i) {
    if (_count == 0) return;
    var target = i;
    if (widget.loop) {
      target = (i % _count + _count) % _count;
    } else {
      target = i.clamp(0, _count - 1);
    }
    _pc.animateToPage(target, duration: NcMotion.slow, curve: NcMotion.smooth);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final s = context.ncStrings;
    final canPrev = widget.loop || _index > 0;
    final canNext = widget.loop || _index < _count - 1;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: widget.height,
            child: Stack(
              children: [
                PageView.builder(
                  controller: _pc,
                  itemCount: _count,
                  padEnds: widget.viewportFraction >= 1,
                  onPageChanged: (i) {
                    setState(() => _index = i);
                    widget.onPageChanged?.call(i);
                  },
                  itemBuilder: (context, i) => Padding(
                    padding: EdgeInsets.symmetric(horizontal: widget.viewportFraction < 1 ? NcSpacing.xs : 0),
                    child: ClipRRect(borderRadius: NcRadii.smAll, child: widget.children[i]),
                  ),
                ),
                if (widget.showArrows && _count > 1) ...[
                  Positioned(
                    left: NcSpacing.sm,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: NcIconButton(icon: Icons.chevron_left_rounded, tooltip: s.previousSlide, bordered: true, onPressed: canPrev ? () => _go(_index - 1) : null),
                    ),
                  ),
                  Positioned(
                    right: NcSpacing.sm,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: NcIconButton(icon: Icons.chevron_right_rounded, tooltip: s.nextSlide, bordered: true, onPressed: canNext ? () => _go(_index + 1) : null),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (_count > 1) ...[
            const SizedBox(height: NcSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < _count; i++)
                  Semantics(
                    button: true,
                    selected: i == _index,
                    label: s.goToSlide(i + 1),
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _go(i),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: AnimatedScale(
                            scale: i == _index ? 1.3 : 1,
                            duration: NcMotion.fast,
                            child: NcDiamond(size: 7, color: i == _index ? nc.primary : nc.line),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Valutazione a stelle
// ---------------------------------------------------------------------------

/// Valutazione a stelle interattiva: anteprima al passaggio del mouse,
/// frecce della tastiera, tocco sulla stella già scelta per azzerare.
/// Con [onChanged] null è in sola lettura.
class NcRatingInput extends StatefulWidget {
  const NcRatingInput({
    super.key,
    required this.value,
    required this.onChanged,
    this.max = 5,
    this.size = 28,
    this.color,
    this.allowClear = true,
    this.label,
  });

  final int value;
  final ValueChanged<int>? onChanged;
  final int max;
  final double size;
  final Color? color;
  /// Toccare la stella già scelta azzera la valutazione.
  final bool allowClear;
  final String? label;

  @override
  State<NcRatingInput> createState() => _NcRatingInputState();
}

class _NcRatingInputState extends State<NcRatingInput> {
  int? _hover;
  final _focus = FocusNode();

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

  void _set(int v) {
    final next = widget.allowClear && v == widget.value ? 0 : v;
    widget.onChanged?.call(next.clamp(0, widget.max));
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final c = widget.color ?? nc.accent;
    final shown = _hover ?? widget.value;

    final stars = Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.max, (i) {
        final filled = i < shown;
        final preview = _hover != null && filled && i >= widget.value;
        return MouseRegion(
          cursor: _enabled ? SystemMouseCursors.click : MouseCursor.defer,
          onEnter: _enabled ? (_) => setState(() => _hover = i + 1) : null,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _enabled
                ? () {
                    _focus.requestFocus();
                    _set(i + 1);
                  }
                : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1),
              child: AnimatedScale(
                scale: _hover == i + 1 ? 1.15 : 1,
                duration: NcMotion.fast,
                child: Icon(
                  filled ? Icons.star_rounded : Icons.star_outline_rounded,
                  size: widget.size,
                  color: filled ? (preview ? c.withValues(alpha: 0.55) : c) : NcColors.textFaint,
                ),
              ),
            ),
          ),
        );
      }),
    );

    return Semantics(
      slider: _enabled,
      label: widget.label,
      value: context.ncStrings.rating(widget.value, widget.max),
      increasedValue: _enabled ? context.ncStrings.rating((widget.value + 1).clamp(0, widget.max), widget.max) : null,
      decreasedValue: _enabled ? context.ncStrings.rating((widget.value - 1).clamp(0, widget.max), widget.max) : null,
      onIncrease: _enabled ? () => widget.onChanged!((widget.value + 1).clamp(0, widget.max)) : null,
      onDecrease: _enabled ? () => widget.onChanged!((widget.value - 1).clamp(0, widget.max)) : null,
      excludeSemantics: true,
      child: Focus(
        focusNode: _focus,
        canRequestFocus: _enabled,
        onKeyEvent: (node, e) {
          if (e is! KeyDownEvent && e is! KeyRepeatEvent) return KeyEventResult.ignored;
          final k = e.logicalKey;
          if (k == LogicalKeyboardKey.arrowRight || k == LogicalKeyboardKey.arrowUp) {
            widget.onChanged?.call((widget.value + 1).clamp(0, widget.max));
            return KeyEventResult.handled;
          }
          if (k == LogicalKeyboardKey.arrowLeft || k == LogicalKeyboardKey.arrowDown) {
            widget.onChanged?.call((widget.value - 1).clamp(0, widget.max));
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: MouseRegion(
          onExit: (_) => setState(() => _hover = null),
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              borderRadius: NcRadii.smAll,
              border: Border.all(color: _focus.hasFocus ? nc.primary : Colors.transparent),
            ),
            child: stars,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Caricamento immagini
// ---------------------------------------------------------------------------

/// Bordo tratteggiato squadrato.
class _DashedBorder extends CustomPainter {
  _DashedBorder(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    const dash = 6.0, gap = 4.0;
    void line(Offset a, Offset b) {
      final total = (b - a).distance;
      final dir = (b - a) / total;
      for (var d = 0.0; d < total; d += dash + gap) {
        canvas.drawLine(a + dir * d, a + dir * (d + dash).clamp(0, total), p);
      }
    }

    final r = Offset.zero & size;
    line(r.topLeft, r.topRight);
    line(r.topRight, r.bottomRight);
    line(r.bottomRight, r.bottomLeft);
    line(r.bottomLeft, r.topLeft);
  }

  @override
  bool shouldRepaint(_DashedBorder old) => old.color != color;
}

/// Caricamento immagini senza dipendenze: il widget mostra anteprime e
/// stati, mentre la scelta del file la fa la tua app in [onAdd]
/// (con image_picker, file_picker, la fotocamera…).
class NcImageUpload extends StatefulWidget {
  const NcImageUpload({
    super.key,
    required this.images,
    required this.onAdd,
    this.onRemove,
    this.maxImages = 6,
    this.uploadProgress,
    this.label,
    this.hint,
    this.errorText,
    this.tileSize = 104,
  });

  final List<ImageProvider> images;

  /// Chiamato toccando l'area di caricamento; null = disabilitato.
  final VoidCallback? onAdd;
  final ValueChanged<int>? onRemove;
  /// Numero massimo di immagini (contando quella in caricamento).
  final int maxImages;

  /// 0..1 mentre un'immagine è in caricamento; null = nessun caricamento.
  final double? uploadProgress;
  final String? label;
  final String? hint;
  final String? errorText;
  /// Lato delle anteprime quadrate.
  final double tileSize;

  @override
  State<NcImageUpload> createState() => _NcImageUploadState();
}

class _NcImageUploadState extends State<NcImageUpload> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final s = context.ncStrings;
    final hasError = widget.errorText != null;
    final full = widget.images.length + (widget.uploadProgress != null ? 1 : 0) >= widget.maxImages;
    final canAdd = widget.onAdd != null && !full;
    final borderColor = hasError ? NcColors.danger : (_hover && canAdd ? nc.primary : NcColors.textFaint);

    Widget dropzone({required bool large}) => Semantics(
          button: true,
          enabled: canAdd,
          label: s.addImage,
          child: MouseRegion(
            cursor: canAdd ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
            onEnter: (_) => setState(() => _hover = true),
            onExit: (_) => setState(() => _hover = false),
            child: GestureDetector(
              onTap: canAdd ? widget.onAdd : null,
              child: CustomPaint(
                foregroundPainter: _DashedBorder(borderColor),
                child: AnimatedContainer(
                  duration: NcMotion.fast,
                  width: large ? double.infinity : widget.tileSize,
                  height: large ? 150 : widget.tileSize,
                  padding: const EdgeInsets.all(NcSpacing.sm),
                  color: _hover && canAdd ? nc.primary.withValues(alpha: 0.06) : nc.raised.withValues(alpha: 0.5),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_photo_alternate_outlined, size: large ? 34 : 26, color: _hover && canAdd ? nc.primary : NcColors.textMuted),
                      const SizedBox(height: NcSpacing.sm),
                      Text(
                        s.addImage.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: nc.typography.label.copyWith(fontSize: large ? 14 : 11, color: NcColors.text),
                      ),
                      if (large) ...[
                        const SizedBox(height: 2),
                        Text(widget.hint ?? s.addImageHint, textAlign: TextAlign.center, style: nc.typography.caption),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );

    final empty = widget.images.isEmpty && widget.uploadProgress == null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Row(
            children: [
              Expanded(
                child: Text(widget.label!.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, color: hasError ? NcColors.danger : NcColors.textMuted)),
              ),
              Text('${widget.images.length}/${widget.maxImages}', style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textFaint)),
            ],
          ),
          const SizedBox(height: NcSpacing.sm),
        ],
        if (empty)
          dropzone(large: true)
        else
          Wrap(
            spacing: NcSpacing.sm,
            runSpacing: NcSpacing.sm,
            children: [
              for (var i = 0; i < widget.images.length; i++)
                _ImageTile(
                  image: widget.images[i],
                  size: widget.tileSize,
                  removeLabel: s.remove('${i + 1}'),
                  onRemove: widget.onRemove == null ? null : () => widget.onRemove!(i),
                ),
              if (widget.uploadProgress != null)
                Container(
                  width: widget.tileSize,
                  height: widget.tileSize,
                  padding: const EdgeInsets.all(NcSpacing.md),
                  decoration: BoxDecoration(color: nc.raised, borderRadius: NcRadii.smAll, border: Border.all(color: nc.line)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(s.uploading.toUpperCase(), textAlign: TextAlign.center, style: nc.typography.label.copyWith(fontSize: 11, color: NcColors.textMuted)),
                      const SizedBox(height: NcSpacing.sm),
                      NcProgressBar(value: widget.uploadProgress, showPercent: false, height: 4),
                    ],
                  ),
                ),
              if (!full && widget.onAdd != null) dropzone(large: false),
            ],
          ),
        if (hasError || full) ...[
          const SizedBox(height: NcSpacing.sm),
          Text(
            widget.errorText ?? s.maxItems(widget.maxImages),
            style: nc.typography.caption.copyWith(color: hasError ? NcColors.danger : NcColors.textMuted),
          ),
        ],
      ],
    );
  }
}

class _ImageTile extends StatefulWidget {
  const _ImageTile({required this.image, required this.size, required this.removeLabel, this.onRemove});

  final ImageProvider image;
  final double size;
  final String removeLabel;
  final VoidCallback? onRemove;

  @override
  State<_ImageTile> createState() => _ImageTileState();
}

class _ImageTileState extends State<_ImageTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          borderRadius: NcRadii.smAll,
          border: Border.all(color: _hover ? NcColors.textFaint : nc.line),
          image: DecorationImage(image: widget.image, fit: BoxFit.cover),
        ),
        child: widget.onRemove == null
            ? null
            : Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Tooltip(
                    message: widget.removeLabel,
                    child: Semantics(
                      button: true,
                      label: widget.removeLabel,
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: widget.onRemove,
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(color: NcColors.night.withValues(alpha: 0.85), borderRadius: NcRadii.smAll),
                            child: const Icon(Icons.close_rounded, size: 16, color: NcColors.text),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tag
// ---------------------------------------------------------------------------

/// Campo per più etichette: Invio o virgola aggiungono, Backspace sul campo
/// vuoto toglie l'ultima. I suggerimenti compaiono sotto come chip.
class NcTagInput extends StatefulWidget {
  const NcTagInput({
    super.key,
    required this.tags,
    required this.onChanged,
    this.suggestions = const [],
    this.maxTags,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
  });

  final List<String> tags;
  final ValueChanged<List<String>> onChanged;
  final List<String> suggestions;
  /// Numero massimo di tag; raggiunto, il campo sparisce.
  final int? maxTags;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;

  @override
  State<NcTagInput> createState() => _NcTagInputState();
}

class _NcTagInputState extends State<NcTagInput> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  bool get _full => widget.maxTags != null && widget.tags.length >= widget.maxTags!;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _add(String raw) {
    final t = raw.trim();
    _controller.clear();
    if (t.isEmpty || _full) return;
    if (widget.tags.any((x) => x.toLowerCase() == t.toLowerCase())) return;
    widget.onChanged([...widget.tags, t]);
  }

  void _removeAt(int i) => widget.onChanged([...widget.tags]..removeAt(i));

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final s = context.ncStrings;
    final hasError = widget.errorText != null;
    final focused = _focus.hasFocus;
    final q = _controller.text.trim().toLowerCase();
    final matches = widget.suggestions
        .where((x) => !widget.tags.any((t) => t.toLowerCase() == x.toLowerCase()))
        .where((x) => q.isEmpty || x.toLowerCase().contains(q))
        .take(8)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Row(
            children: [
              Expanded(
                child: Text(widget.label!.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, color: hasError ? NcColors.danger : NcColors.textMuted)),
              ),
              if (widget.maxTags != null)
                Text('${widget.tags.length}/${widget.maxTags}', style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textFaint)),
            ],
          ),
          const SizedBox(height: NcSpacing.sm),
        ],
        GestureDetector(
          onTap: () => _focus.requestFocus(),
          child: AnimatedContainer(
            duration: NcMotion.fast,
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(horizontal: NcSpacing.sm, vertical: NcSpacing.sm),
            decoration: BoxDecoration(
              color: nc.raised,
              borderRadius: NcRadii.smAll,
              border: Border.all(color: hasError ? NcColors.danger : (focused ? nc.primary : nc.line), width: focused || hasError ? 2 : 1),
            ),
            child: Wrap(
              spacing: NcSpacing.xs + 2,
              runSpacing: NcSpacing.xs + 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (var i = 0; i < widget.tags.length; i++)
                  _Tag(label: widget.tags[i], removeLabel: s.remove(widget.tags[i]), onRemove: () => _removeAt(i)),
                if (!_full)
                  ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 140, maxWidth: 260),
                    child: IntrinsicWidth(
                      child: Focus(
                        onKeyEvent: (node, e) {
                          if (e is KeyDownEvent && e.logicalKey == LogicalKeyboardKey.backspace && _controller.text.isEmpty && widget.tags.isNotEmpty) {
                            _removeAt(widget.tags.length - 1);
                            return KeyEventResult.handled;
                          }
                          return KeyEventResult.ignored;
                        },
                        child: TextField(
                          controller: _controller,
                          focusNode: _focus,
                          cursorColor: nc.primary,
                          style: nc.typography.body.copyWith(color: NcColors.text, fontSize: 15),
                          onChanged: (v) {
                            if (v.endsWith(',')) _add(v.substring(0, v.length - 1));
                          },
                          onSubmitted: (v) {
                            _add(v);
                            _focus.requestFocus();
                          },
                          decoration: InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                            hintText: widget.tags.isEmpty ? (widget.hint ?? s.addTagHint) : null,
                            hintStyle: nc.typography.body.copyWith(color: NcColors.textFaint, fontSize: 15),
                            contentPadding: const EdgeInsets.symmetric(horizontal: NcSpacing.xs, vertical: 8),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (hasError || widget.helperText != null || _full) ...[
          const SizedBox(height: NcSpacing.sm),
          Text(
            widget.errorText ?? (_full ? s.maxItems(widget.maxTags!) : widget.helperText!),
            style: nc.typography.caption.copyWith(color: hasError ? NcColors.danger : NcColors.textMuted),
          ),
        ],
        if (matches.isNotEmpty && !_full && (focused || q.isNotEmpty)) ...[
          const SizedBox(height: NcSpacing.sm),
          Wrap(
            spacing: NcSpacing.xs + 2,
            runSpacing: NcSpacing.xs + 2,
            children: [
              for (final m in matches)
                _Suggestion(label: m, onTap: () {
                  _add(m);
                  _focus.requestFocus();
                }),
            ],
          ),
        ],
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.removeLabel, required this.onRemove});

  final String label;
  final String removeLabel;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Container(
      padding: const EdgeInsets.only(left: NcSpacing.sm, right: 2),
      height: 30,
      decoration: BoxDecoration(
        color: nc.primary.withValues(alpha: 0.14),
        border: Border.all(color: nc.primary.withValues(alpha: 0.5)),
        borderRadius: NcRadii.smAll,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: nc.typography.body.copyWith(color: NcColors.text, fontSize: 14, height: 1.1)),
          Tooltip(
            message: removeLabel,
            child: Semantics(
              button: true,
              label: removeLabel,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: onRemove,
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(Icons.close_rounded, size: 15, color: nc.primary),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Suggestion extends StatefulWidget {
  const _Suggestion({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_Suggestion> createState() => _SuggestionState();
}

class _SuggestionState extends State<_Suggestion> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: NcMotion.fast,
          height: 28,
          padding: const EdgeInsets.symmetric(horizontal: NcSpacing.sm),
          decoration: BoxDecoration(
            color: _hover ? nc.raised : Colors.transparent,
            border: Border.all(color: _hover ? NcColors.textFaint : nc.line),
            borderRadius: NcRadii.smAll,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add_rounded, size: 14, color: NcColors.textMuted),
              const SizedBox(width: 2),
              Text(widget.label, style: nc.typography.body.copyWith(color: NcColors.textMuted, fontSize: 13, height: 1.1)),
            ],
          ),
        ),
      ),
    );
  }
}
