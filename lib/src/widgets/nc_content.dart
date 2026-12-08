import 'package:flutter/material.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';
import 'nc_feedback.dart';

/// Card con immagine a tutta superficie e testo sovrapposto in basso
/// (veicoli, proprietà, luoghi). Al passaggio del mouse l'immagine si
/// ingrandisce leggermente.
class NcMediaCard extends StatefulWidget {
  const NcMediaCard({
    super.key,
    required this.title,
    this.image,
    this.background,
    this.subtitle,
    this.kicker,
    this.trailing,
    this.badges = const [],
    this.aspectRatio = 16 / 10,
    this.accentTop = false,
    this.onTap,
  }) : assert(image != null || background != null, 'Serve image o background');

  final String title;
  final ImageProvider? image;

  /// Alternativa all'immagine: qualsiasi widget (gradiente, illustrazione).
  final Widget? background;
  final String? subtitle;
  final String? kicker;

  /// In basso a destra, ad esempio il prezzo.
  final Widget? trailing;

  /// In alto a sinistra, ad esempio NcBadge.
  final List<Widget> badges;
  /// Proporzione larghezza/altezza della card.
  final double aspectRatio;
  final bool accentTop;
  final VoidCallback? onTap;

  @override
  State<NcMediaCard> createState() => _NcMediaCardState();
}

class _NcMediaCardState extends State<NcMediaCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final media = widget.image != null
        ? Image(image: widget.image!, fit: BoxFit.cover, width: double.infinity, height: double.infinity)
        : widget.background!;

    return Semantics(
      button: widget.onTap != null,
      label: widget.title,
      child: MouseRegion(
        cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AspectRatio(
            aspectRatio: widget.aspectRatio,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: NcRadii.smAll,
                border: Border.all(color: _hover ? NcColors.textFaint : nc.line),
                boxShadow: NcShadows.soft,
              ),
              child: ClipRRect(
                borderRadius: NcRadii.smAll,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AnimatedScale(scale: _hover ? 1.04 : 1, duration: NcMotion.slow, curve: NcMotion.smooth, child: media),
                    // Velo scuro in basso per leggere il testo.
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x00000000), Color(0x33000000), Color(0xE610121F)],
                          stops: [0.3, 0.55, 1],
                        ),
                      ),
                    ),
                    if (widget.accentTop)
                      Positioned(top: 0, left: 0, right: 0, height: 3, child: ColoredBox(color: nc.primary)),
                    if (widget.badges.isNotEmpty)
                      Positioned(
                        top: NcSpacing.md,
                        left: NcSpacing.md,
                        right: NcSpacing.md,
                        child: Wrap(spacing: NcSpacing.sm, runSpacing: NcSpacing.sm, children: widget.badges),
                      ),
                    Positioned(
                      left: NcSpacing.lg,
                      right: NcSpacing.lg,
                      bottom: NcSpacing.lg,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (widget.kicker != null)
                                  Text(widget.kicker!.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, color: nc.primary)),
                                Text(
                                  widget.title.toUpperCase(),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: nc.typography.title.copyWith(
                                    fontSize: 26,
                                    shadows: const [Shadow(color: Color(0x99000000), blurRadius: 8)],
                                  ),
                                ),
                                if (widget.subtitle != null)
                                  Text(widget.subtitle!, maxLines: 1, overflow: TextOverflow.ellipsis, style: nc.typography.body.copyWith(color: NcColors.text.withValues(alpha: 0.8))),
                              ],
                            ),
                          ),
                          if (widget.trailing != null) ...[const SizedBox(width: NcSpacing.md), widget.trailing!],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum NcStepStatus { done, active, pending, failed }

/// Passo di [NcTimeline].
class NcTimelineStep {
  const NcTimelineStep({required this.title, this.description, this.time, this.status = NcStepStatus.pending});

  final String title;
  final String? description;
  final String? time;
  /// Stato del passo: done, active, pending, failed.
  final NcStepStatus status;
}

/// Sequenza verticale di passi collegati da una linea. Il segno di ogni
/// passo è un rombo: pieno se fatto, bordato e pulsante se in corso.
class NcTimeline extends StatelessWidget {
  const NcTimeline({super.key, required this.steps});

  final List<NcTimelineStep> steps;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < steps.length; i++)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: 28,
                  child: Column(
                    children: [
                      _StepMarker(status: steps[i].status),
                      if (i < steps.length - 1)
                        Expanded(
                          child: Container(
                            width: 2,
                            margin: const EdgeInsets.symmetric(vertical: 2),
                            color: steps[i].status == NcStepStatus.done ? nc.primary : nc.line,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: NcSpacing.md),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: i < steps.length - 1 ? NcSpacing.xl : 0),
                    child: _StepText(step: steps[i]),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _StepText extends StatelessWidget {
  const _StepText({required this.step});

  final NcTimelineStep step;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final s = context.ncStrings;
    final color = switch (step.status) {
      NcStepStatus.done => NcColors.textMuted,
      NcStepStatus.active => NcColors.text,
      NcStepStatus.pending => NcColors.textFaint,
      NcStepStatus.failed => NcColors.danger,
    };
    final statusLabel = switch (step.status) {
      NcStepStatus.done => s.stepDone,
      NcStepStatus.active => s.stepActive,
      NcStepStatus.pending => s.stepPending,
      NcStepStatus.failed => s.stepFailed,
    };
    return Semantics(
      label: '${step.title}, $statusLabel',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(step.title.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 15, letterSpacing: 1, color: color)),
              ),
              if (step.status == NcStepStatus.active)
                Text(s.stepActive.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 11, color: nc.primary))
              else if (step.time != null)
                Text(step.time!, style: nc.typography.caption),
            ],
          ),
          if (step.description != null) ...[
            const SizedBox(height: 2),
            Text(step.description!, style: nc.typography.body.copyWith(
              color: step.status == NcStepStatus.pending ? NcColors.textFaint : NcColors.textMuted,
              fontSize: 13,
            )),
          ],
        ],
      ),
    );
  }
}

class _StepMarker extends StatefulWidget {
  const _StepMarker({required this.status});

  final NcStepStatus status;

  @override
  State<_StepMarker> createState() => _StepMarkerState();
}

class _StepMarkerState extends State<_StepMarker> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));

  @override
  void initState() {
    super.initState();
    if (widget.status == NcStepStatus.active) _pulse.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(_StepMarker old) {
    super.didUpdateWidget(old);
    if (widget.status == NcStepStatus.active && !_pulse.isAnimating) _pulse.repeat(reverse: true);
    if (widget.status != NcStepStatus.active && _pulse.isAnimating) _pulse.stop();
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final (Color fill, Color border, IconData? icon) = switch (widget.status) {
      NcStepStatus.done => (nc.primary, nc.primary, Icons.check_rounded),
      NcStepStatus.active => (nc.surface, nc.primary, null),
      NcStepStatus.pending => (nc.surface, nc.line, null),
      NcStepStatus.failed => (NcColors.danger, NcColors.danger, Icons.close_rounded),
    };
    return SizedBox.square(
      dimension: 24,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (widget.status == NcStepStatus.active)
            FadeTransition(
              opacity: Tween(begin: 0.15, end: 0.45).animate(_pulse),
              child: Transform.rotate(angle: 0.785398, child: Container(width: 17, height: 17, color: nc.primary)),
            ),
          Transform.rotate(
            angle: 0.785398,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(color: fill, border: Border.all(color: border, width: 2)),
            ),
          ),
          if (widget.status == NcStepStatus.active)
            Transform.rotate(angle: 0.785398, child: Container(width: 5, height: 5, color: nc.primary)),
          if (icon != null) Icon(icon, size: 10, color: nc.onPrimary),
        ],
      ),
    );
  }
}

/// Obiettivo di [NcChecklist].
class NcChecklistItem {
  const NcChecklistItem({required this.label, this.done = false, this.optional = false, this.detail});

  final String label;
  /// Obiettivo completato (spuntato e barrato).
  final bool done;
  /// Facoltativo: non conta nel totale.
  final bool optional;

  /// Testo a destra, es. "2/3" o "+$500".
  final String? detail;
}

/// Elenco di obiettivi con avanzamento. Gli obiettivi facoltativi non
/// contano nel totale.
class NcChecklist extends StatelessWidget {
  const NcChecklist({super.key, required this.items, this.title, this.onToggle});

  final List<NcChecklistItem> items;
  final String? title;

  /// Se presente, gli obiettivi si possono spuntare a mano.
  final ValueChanged<int>? onToggle;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final required = items.where((i) => !i.optional).toList();
    final done = required.where((i) => i.done).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(child: Text((title ?? context.ncStrings.objectives).toUpperCase(), style: nc.typography.title.copyWith(fontSize: 20))),
            Text('$done/${required.length}', style: nc.typography.title.copyWith(fontSize: 20, color: done == required.length ? NcColors.palmGreen : nc.primary)),
          ],
        ),
        const SizedBox(height: NcSpacing.sm),
        NcProgressBar(value: required.isEmpty ? 1 : done / required.length, showPercent: false, height: 4, color: done == required.length ? NcColors.palmGreen : null),
        const SizedBox(height: NcSpacing.md),
        for (var i = 0; i < items.length; i++) _ChecklistRow(item: items[i], onTap: onToggle == null ? null : () => onToggle!(i)),
      ],
    );
  }
}

class _ChecklistRow extends StatelessWidget {
  const _ChecklistRow({required this.item, this.onTap});

  final NcChecklistItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Semantics(
      checked: item.done,
      label: item.label,
      child: MouseRegion(
        cursor: onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: NcSpacing.sm),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: NcMotion.fast,
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: item.done ? NcColors.palmGreen : Colors.transparent,
                    borderRadius: NcRadii.smAll,
                    border: Border.all(color: item.done ? NcColors.palmGreen : (item.optional ? nc.line : NcColors.textFaint), width: 1.5),
                  ),
                  child: item.done ? const Icon(Icons.check_rounded, size: 14, color: NcColors.night) : null,
                ),
                const SizedBox(width: NcSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.label,
                        style: nc.typography.body.copyWith(
                          fontSize: 15,
                          color: item.done ? NcColors.textFaint : NcColors.text,
                          decoration: item.done ? TextDecoration.lineThrough : null,
                          decorationColor: NcColors.textFaint,
                        ),
                      ),
                      if (item.optional)
                        Text(context.ncStrings.optional.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 11, color: nc.accent)),
                    ],
                  ),
                ),
                if (item.detail != null) ...[
                  const SizedBox(width: NcSpacing.md),
                  Text(item.detail!, style: nc.typography.label.copyWith(fontSize: 13, color: item.done ? NcColors.textFaint : NcColors.textMuted)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
