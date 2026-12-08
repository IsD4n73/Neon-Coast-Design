import 'package:flutter/material.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';
import 'nc_brand.dart';
import 'nc_controls.dart';

/// Riquadro statistica: etichetta, numero grande condensato, variazione.
class NcStatTile extends StatelessWidget {
  const NcStatTile({
    super.key,
    required this.label,
    required this.value,
    this.delta,
    this.deltaSuffix = '%',
    this.caption,
    this.icon,
    this.valueColor,
    this.invertDelta = false,
  });

  final String label;

  /// Già formattato (es. "$1,250,000", "47", "12h 30m").
  final String value;

  /// Variazione: positiva ▲ verde, negativa ▼ rossa.
  final double? delta;
  /// Unità della variazione (es. "%", "" per valori assoluti).
  final String deltaSuffix;
  /// Testo piccolo accanto alla variazione (es. "questa settimana").
  final String? caption;
  final IconData? icon;
  /// Colore del numero; default testo chiaro.
  final Color? valueColor;

  /// Per metriche dove scendere è positivo (es. livello di allerta).
  final bool invertDelta;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final d = delta;
    final good = d == null ? true : (invertDelta ? d <= 0 : d >= 0);
    final dColor = d == null || d == 0 ? NcColors.textMuted : (good ? NcColors.palmGreen : NcColors.danger);
    final arrow = d == null || d == 0 ? '■' : (d > 0 ? '▲' : '▼');
    final dText = d == null ? null : '$arrow ${d > 0 ? '+' : ''}${d.toStringAsFixed(d.truncateToDouble() == d ? 0 : 1)}$deltaSuffix';

    return Semantics(
      container: true,
      label: '$label: $value${dText == null ? '' : ', $dText'}',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(NcSpacing.lg),
        decoration: BoxDecoration(
          color: nc.surface,
          borderRadius: NcRadii.smAll,
          border: Border.all(color: nc.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(child: Text(label.toUpperCase(), maxLines: 1, overflow: TextOverflow.ellipsis, style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted))),
                if (icon != null) Icon(icon, size: 18, color: NcColors.textFaint),
              ],
            ),
            const SizedBox(height: NcSpacing.sm),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(value, style: nc.typography.numeric.copyWith(fontSize: 34, height: 1, color: valueColor ?? NcColors.text)),
            ),
            if (dText != null || caption != null) ...[
              const SizedBox(height: NcSpacing.sm),
              Row(
                children: [
                  if (dText != null) Text(dText, style: nc.typography.label.copyWith(fontSize: 13, letterSpacing: 0.4, color: dColor)),
                  if (dText != null && caption != null) const SizedBox(width: NcSpacing.sm),
                  if (caption != null) Flexible(child: Text(caption!, overflow: TextOverflow.ellipsis, style: nc.typography.caption)),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Voce di [NcAccordion].
class NcAccordionItem {
  const NcAccordionItem({required this.title, this.body, this.child, this.icon}) : assert(body != null || child != null);

  final String title;
  /// Testo della sezione aperta; in alternativa child.
  final String? body;
  final Widget? child;
  final IconData? icon;
}

/// Sezioni che si aprono e si chiudono. La sezione aperta ha la barra
/// primaria a sinistra.
class NcAccordion extends StatefulWidget {
  const NcAccordion({super.key, required this.items, this.allowMultiple = false, this.initiallyOpen = const {}});

  final List<NcAccordionItem> items;
  /// Permette più sezioni aperte insieme.
  final bool allowMultiple;
  /// Indici delle sezioni aperte all'inizio.
  final Set<int> initiallyOpen;

  @override
  State<NcAccordion> createState() => _NcAccordionState();
}

class _NcAccordionState extends State<NcAccordion> {
  late final Set<int> _open = {...widget.initiallyOpen};

  void _toggle(int i) => setState(() {
        if (_open.contains(i)) {
          _open.remove(i);
        } else {
          if (!widget.allowMultiple) _open.clear();
          _open.add(i);
        }
      });

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Container(
      decoration: BoxDecoration(
        color: nc.surface,
        borderRadius: NcRadii.smAll,
        border: Border.all(color: nc.line),
      ),
      child: ClipRRect(
        borderRadius: NcRadii.smAll,
        child: Column(
          children: [
            for (var i = 0; i < widget.items.length; i++) ...[
              if (i > 0) Container(height: 1, color: nc.line),
              _AccordionSection(item: widget.items[i], open: _open.contains(i), onTap: () => _toggle(i)),
            ],
          ],
        ),
      ),
    );
  }
}

class _AccordionSection extends StatefulWidget {
  const _AccordionSection({required this.item, required this.open, required this.onTap});

  final NcAccordionItem item;
  final bool open;
  final VoidCallback onTap;

  @override
  State<_AccordionSection> createState() => _AccordionSectionState();
}

class _AccordionSectionState extends State<_AccordionSection> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final item = widget.item;
    return AnimatedContainer(
      duration: NcMotion.fast,
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: widget.open ? nc.primary : Colors.transparent, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: widget.open,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => _hover = true),
              onExit: (_) => setState(() => _hover = false),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.onTap,
                child: Container(
                  color: _hover ? nc.raised : Colors.transparent,
                  padding: const EdgeInsets.fromLTRB(NcSpacing.lg - 3, NcSpacing.lg, NcSpacing.lg, NcSpacing.lg),
                  child: Row(
                    children: [
                      if (item.icon != null) ...[
                        Icon(item.icon, size: 19, color: widget.open ? nc.primary : NcColors.textMuted),
                        const SizedBox(width: NcSpacing.md),
                      ],
                      Expanded(child: Text(item.title.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 15, letterSpacing: 1))),
                      AnimatedRotation(
                        turns: widget.open ? 0.125 : 0,
                        duration: NcMotion.normal,
                        child: Icon(Icons.add_rounded, color: widget.open ? nc.primary : NcColors.textMuted),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: NcMotion.normal,
            curve: NcMotion.smooth,
            alignment: Alignment.topCenter,
            child: widget.open
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(NcSpacing.lg - 3, 0, NcSpacing.lg, NcSpacing.lg),
                    child: item.child ?? Text(item.body!, style: nc.typography.body),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// Colonna di [NcTable].
class NcTableColumn {
  const NcTableColumn(this.label, {this.flex = 1, this.numeric = false, this.width});

  final String label;
  final int flex;

  /// Allinea a destra (numeri, prezzi).
  final bool numeric;

  /// Larghezza fissa; ha la precedenza su [flex].
  final double? width;
}

/// Tabella semplice: intestazione condensata, righe con divisori e hover.
/// Le celle possono essere stringhe o widget.
class NcTable extends StatelessWidget {
  const NcTable({super.key, required this.columns, required this.rows, this.onRowTap, this.highlightRow});

  final List<NcTableColumn> columns;
  final List<List<Object>> rows;
  final ValueChanged<int>? onRowTap;

  /// Indice della riga da evidenziare (es. "tu").
  final int? highlightRow;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;

    Widget cell(NcTableColumn col, Widget child) {
      final aligned = Align(alignment: col.numeric ? Alignment.centerRight : Alignment.centerLeft, child: child);
      return col.width != null ? SizedBox(width: col.width, child: aligned) : Expanded(flex: col.flex, child: aligned);
    }

    return Container(
      decoration: BoxDecoration(color: nc.surface, borderRadius: NcRadii.smAll, border: Border.all(color: nc.line)),
      child: ClipRRect(
        borderRadius: NcRadii.smAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: NcSpacing.lg, vertical: NcSpacing.md),
              decoration: BoxDecoration(color: nc.raised, border: Border(bottom: BorderSide(color: nc.line))),
              child: Row(
                children: [
                  for (final c in columns)
                    cell(c, Text(c.label.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted))),
                ],
              ),
            ),
            for (var r = 0; r < rows.length; r++)
              _TableRow(
                highlighted: r == highlightRow,
                last: r == rows.length - 1,
                onTap: onRowTap == null ? null : () => onRowTap!(r),
                children: [
                  for (var c = 0; c < columns.length; c++)
                    cell(
                      columns[c],
                      rows[r][c] is Widget
                          ? rows[r][c] as Widget
                          : Text(
                              '${rows[r][c]}',
                              overflow: TextOverflow.ellipsis,
                              style: columns[c].numeric
                                  ? nc.typography.label.copyWith(fontSize: 15, letterSpacing: 0.4, fontFeatures: const [FontFeature.tabularFigures()])
                                  : nc.typography.body.copyWith(color: NcColors.text),
                            ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _TableRow extends StatefulWidget {
  const _TableRow({required this.children, required this.highlighted, required this.last, this.onTap});

  final List<Widget> children;
  final bool highlighted;
  final bool last;
  final VoidCallback? onTap;

  @override
  State<_TableRow> createState() => _TableRowState();
}

class _TableRowState extends State<_TableRow> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return MouseRegion(
      cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.fromLTRB(NcSpacing.lg - 3, NcSpacing.md, NcSpacing.lg, NcSpacing.md),
          decoration: BoxDecoration(
            color: widget.highlighted
                ? nc.primary.withValues(alpha: 0.10)
                : _hover
                    ? nc.raised
                    : Colors.transparent,
            border: Border(
              left: BorderSide(color: widget.highlighted ? nc.primary : Colors.transparent, width: 3),
              bottom: widget.last ? BorderSide.none : BorderSide(color: nc.line),
            ),
          ),
          child: Row(children: widget.children),
        ),
      ),
    );
  }
}

/// Riga di classifica: posizione, avatar, nome, sottotitolo, punteggio.
/// I primi tre hanno la posizione colorata (oro, argento, bronzo).
class NcLeaderboardRow extends StatelessWidget {
  const NcLeaderboardRow({
    super.key,
    required this.rank,
    required this.name,
    required this.score,
    this.subtitle,
    this.initials,
    this.image,
    this.isMe = false,
    this.trend,
    this.onTap,
  });

  final int rank;
  final String name;

  /// Già formattato (es. "12,450", "$3.2M").
  final String score;
  final String? subtitle;
  final String? initials;
  final ImageProvider? image;

  /// Evidenzia la riga dell'utente.
  final bool isMe;

  /// Posizioni guadagnate (+) o perse (−) rispetto all'ultima volta.
  final int? trend;
  final VoidCallback? onTap;

  static const _podium = [NcColors.gold, Color(0xFFC4C9D4), Color(0xFFCD8A55)];

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final podium = rank >= 1 && rank <= 3 ? _podium[rank - 1] : null;
    return Semantics(
      label: '$rank°, $name, $score',
      button: onTap != null,
      child: _TableRow(
        highlighted: isMe,
        last: true,
        onTap: onTap,
        children: [
          SizedBox(
            width: 40,
            child: Row(
              children: [
                if (rank == 1) ...[const NcDiamond(size: 8), const SizedBox(width: 3)],
                Text('$rank', style: nc.typography.title.copyWith(fontSize: 22, color: podium ?? NcColors.textMuted)),
              ],
            ),
          ),
          const SizedBox(width: NcSpacing.sm),
          NcAvatar(initials: initials ?? name.characters.first.toUpperCase(), image: image, size: 38, ring: rank <= 3),
          const SizedBox(width: NcSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(child: Text(name, overflow: TextOverflow.ellipsis, style: nc.typography.subtitle)),
                    if (isMe) ...[
                      const SizedBox(width: NcSpacing.sm),
                      Text(context.ncStrings.you.toUpperCase(),style: nc.typography.label.copyWith(fontSize: 11, color: nc.primary)),
                    ],
                  ],
                ),
                if (subtitle != null) Text(subtitle!, overflow: TextOverflow.ellipsis, style: nc.typography.caption),
              ],
            ),
          ),
          if (trend != null && trend != 0) ...[
            Text(
              '${trend! > 0 ? '▲' : '▼'}${trend!.abs()}',
              style: nc.typography.label.copyWith(fontSize: 12, color: trend! > 0 ? NcColors.palmGreen : NcColors.danger),
            ),
            const SizedBox(width: NcSpacing.md),
          ],
          Text(score, style: nc.typography.title.copyWith(fontSize: 20, fontFeatures: const [FontFeature.tabularFigures()])),
        ],
      ),
    );
  }
}

/// Contenitore per una lista di [NcLeaderboardRow] con divisori.
class NcLeaderboard extends StatelessWidget {
  const NcLeaderboard({super.key, required this.rows, this.title});

  final List<NcLeaderboardRow> rows;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Container(
      decoration: BoxDecoration(color: nc.surface, borderRadius: NcRadii.smAll, border: Border.all(color: nc.line)),
      child: ClipRRect(
        borderRadius: NcRadii.smAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (title != null)
              Container(
                padding: const EdgeInsets.all(NcSpacing.lg),
                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: nc.line))),
                child: Text(title!.toUpperCase(), style: nc.typography.title.copyWith(fontSize: 20)),
              ),
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) Container(height: 1, color: nc.line),
              rows[i],
            ],
          ],
        ),
      ),
    );
  }
}
