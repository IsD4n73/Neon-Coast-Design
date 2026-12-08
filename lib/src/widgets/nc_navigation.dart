import 'package:flutter/material.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';
import 'nc_app_bar.dart';
import 'nc_select.dart';

/// Voce di [NcSideNav].
class NcSideNavItem {
  const NcSideNavItem({required this.icon, required this.label, this.badge, this.section});

  final IconData icon;
  final String label;

  /// Testo breve a destra (es. "3", "NEW").
  final String? badge;

  /// Se presente, mostra un'intestazione di gruppo prima di questa voce.
  final String? section;
}

/// Navigazione laterale per tablet e desktop. Espansa mostra icone ed
/// etichette; ridotta solo le icone, con l'etichetta nel tooltip.
/// La voce attiva ha la barra primaria a sinistra.
class NcSideNav extends StatelessWidget {
  const NcSideNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.expanded = true,
    this.onToggleExpanded,
    this.header,
    this.footer,
    this.expandedWidth = 248,
    this.collapsedWidth = 72,
  });

  final List<NcSideNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  /// Espansa (icone ed etichette) o ridotta (solo icone).
  final bool expanded;

  /// Se presente mostra il pulsante per espandere/ridurre.
  final VoidCallback? onToggleExpanded;

  /// In alto (es. NcBrandMark). Da ridotta viene nascosto.
  final Widget? header;

  /// In fondo (es. avatar dell'utente).
  final Widget? footer;
  /// Larghezza da espansa.
  final double expandedWidth;
  /// Larghezza da ridotta.
  final double collapsedWidth;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final s = context.ncStrings;
    return AnimatedContainer(
      duration: NcMotion.normal,
      curve: NcMotion.smooth,
      width: expanded ? expandedWidth : collapsedWidth,
      decoration: BoxDecoration(
        color: nc.surface,
        border: Border(right: BorderSide(color: nc.line)),
      ),
      child: ClipRect(
        child: OverflowBox(
          alignment: Alignment.topLeft,
          minWidth: 0,
          maxWidth: expanded ? expandedWidth : collapsedWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 64,
                child: Row(
                  children: [
                    if (expanded && header != null)
                      Expanded(child: Padding(padding: const EdgeInsets.only(left: NcSpacing.lg), child: header))
                    else
                      const Spacer(),
                    if (onToggleExpanded != null)
                      Padding(
                        padding: EdgeInsets.only(right: expanded ? NcSpacing.sm : (collapsedWidth - 40) / 2),
                        child: NcIconButton(
                          icon: expanded ? Icons.chevron_left_rounded : Icons.menu_rounded,
                          tooltip: expanded ? s.collapseMenu : s.expandMenu,
                          onPressed: onToggleExpanded,
                        ),
                      ),
                  ],
                ),
              ),
              Container(height: 1, color: nc.line),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: NcSpacing.sm),
                  children: [
                    for (var i = 0; i < items.length; i++) ...[
                      if (items[i].section != null)
                        expanded
                            ? Padding(
                                padding: const EdgeInsets.fromLTRB(NcSpacing.lg, NcSpacing.lg, NcSpacing.lg, NcSpacing.xs),
                                child: Text(items[i].section!.toUpperCase(),
                                    maxLines: 1,
                                    overflow: TextOverflow.clip,
                                    softWrap: false,
                                    style: nc.typography.label.copyWith(fontSize: 11, color: NcColors.textFaint)),
                              )
                            : Padding(
                                padding: const EdgeInsets.symmetric(vertical: NcSpacing.sm, horizontal: NcSpacing.lg),
                                child: Container(height: 1, color: nc.line),
                              ),
                      _SideNavTile(
                        item: items[i],
                        selected: i == selectedIndex,
                        expanded: expanded,
                        onTap: () => onSelected(i),
                      ),
                    ],
                  ],
                ),
              ),
              if (footer != null) ...[
                Container(height: 1, color: nc.line),
                Padding(padding: const EdgeInsets.all(NcSpacing.md), child: footer),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SideNavTile extends StatefulWidget {
  const _SideNavTile({required this.item, required this.selected, required this.expanded, required this.onTap});

  final NcSideNavItem item;
  final bool selected;
  final bool expanded;
  final VoidCallback onTap;

  @override
  State<_SideNavTile> createState() => _SideNavTileState();
}

class _SideNavTileState extends State<_SideNavTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final item = widget.item;
    final color = widget.selected ? nc.primary : (_hover ? NcColors.text : NcColors.textMuted);

    Widget tile = Semantics(
      button: true,
      selected: widget.selected,
      label: item.label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: NcMotion.fast,
            height: 44,
            margin: const EdgeInsets.symmetric(vertical: 1),
            decoration: BoxDecoration(
              color: widget.selected ? nc.raised : (_hover ? nc.raised.withValues(alpha: 0.5) : Colors.transparent),
              border: Border(left: BorderSide(color: widget.selected ? nc.primary : Colors.transparent, width: 3)),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 69, // 72 - bordo
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(item.icon, size: 22, color: color),
                      if (!widget.expanded && item.badge != null)
                        Positioned(
                          top: 6,
                          right: 16,
                          child: Transform.rotate(angle: 0.785398, child: Container(width: 7, height: 7, color: nc.accent)),
                        ),
                    ],
                  ),
                ),
                if (widget.expanded) ...[
                  Expanded(
                    child: Text(
                      item.label.toUpperCase(),
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.fade,
                      style: nc.typography.label.copyWith(fontSize: 14, letterSpacing: 1.1, color: widget.selected ? NcColors.text : color),
                    ),
                  ),
                  if (item.badge != null)
                    Container(
                      margin: const EdgeInsets.only(right: NcSpacing.md),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                      decoration: BoxDecoration(color: nc.accent, borderRadius: NcRadii.smAll),
                      child: Text(item.badge!, style: nc.typography.label.copyWith(fontSize: 11, letterSpacing: 0.4, color: NcColors.night)),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    if (!widget.expanded) tile = NcTooltip(message: item.label, child: tile);
    return tile;
  }
}

/// Paginazione: frecce, numeri di pagina con "…" e pagina corrente piena.
/// Con [compact] mostra solo "Pagina X di Y" tra le frecce.
class NcPagination extends StatelessWidget {
  const NcPagination({
    super.key,
    required this.page,
    required this.totalPages,
    required this.onChanged,
    this.siblings = 1,
    this.compact = false,
  }) : assert(totalPages >= 1);

  /// Pagina corrente, da 1.
  final int page;
  final int totalPages;
  final ValueChanged<int> onChanged;

  /// Quante pagine mostrare ai lati della corrente.
  final int siblings;
  final bool compact;

  /// Pagine da mostrare; null = "…".
  static List<int?> pagesFor(int page, int total, int siblings) {
    // Con poche pagine i puntini non risparmiano spazio: mostrale tutte.
    if (total <= 2 * siblings + 5) return [for (var p = 1; p <= total; p++) p];
    final pages = <int?>[];
    final from = (page - siblings).clamp(1, total);
    final to = (page + siblings).clamp(1, total);
    if (from > 1) pages.add(1);
    if (from > 3) pages.add(null);
    if (from == 3) pages.add(2);
    for (var p = from; p <= to; p++) {
      pages.add(p);
    }
    if (to == total - 2) pages.add(total - 1);
    if (to < total - 2) pages.add(null);
    if (to < total) pages.add(total);
    return pages;
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final s = context.ncStrings;
    final p = page.clamp(1, totalPages);
    final prev = NcIconButton(
      icon: Icons.chevron_left_rounded,
      tooltip: s.previousPage,
      bordered: true,
      onPressed: p > 1 ? () => onChanged(p - 1) : null,
    );
    final next = NcIconButton(
      icon: Icons.chevron_right_rounded,
      tooltip: s.nextPage,
      bordered: true,
      onPressed: p < totalPages ? () => onChanged(p + 1) : null,
    );

    return Semantics(
      container: true,
      label: s.pageOf(p, totalPages),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          prev,
          const SizedBox(width: NcSpacing.sm),
          if (compact)
            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: NcSpacing.sm),
                child: Text(
                  s.pageOf(p, totalPages).toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: nc.typography.label.copyWith(fontSize: 13, color: NcColors.textMuted),
                ),
              ),
            )
          else
            for (final n in pagesFor(p, totalPages, siblings))
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: n == null
                    ? SizedBox(width: 28, child: Center(child: Text('…', style: nc.typography.body.copyWith(color: NcColors.textFaint))))
                    : _PageButton(page: n, selected: n == p, tooltip: s.goToPage(n), onTap: () => onChanged(n)),
              ),
          const SizedBox(width: NcSpacing.sm),
          next,
        ],
      ),
    );
  }
}

class _PageButton extends StatefulWidget {
  const _PageButton({required this.page, required this.selected, required this.tooltip, required this.onTap});

  final int page;
  final bool selected;
  final String tooltip;
  final VoidCallback onTap;

  @override
  State<_PageButton> createState() => _PageButtonState();
}

class _PageButtonState extends State<_PageButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Semantics(
      button: true,
      selected: widget.selected,
      label: widget.tooltip,
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.selected ? null : widget.onTap,
          child: AnimatedContainer(
            duration: NcMotion.fast,
            constraints: const BoxConstraints(minWidth: 38),
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: NcSpacing.sm),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: widget.selected ? nc.primary : (_hover ? nc.raised : Colors.transparent),
              borderRadius: NcRadii.smAll,
              border: Border.all(color: widget.selected ? nc.primary : (_hover ? nc.line : Colors.transparent)),
            ),
            child: Text(
              '${widget.page}',
              style: nc.typography.label.copyWith(fontSize: 16, letterSpacing: 0.3, color: widget.selected ? nc.onPrimary : NcColors.text),
            ),
          ),
        ),
      ),
    );
  }
}

/// Passo di [NcBreadcrumbs].
class NcBreadcrumb {
  const NcBreadcrumb(this.label, {this.onTap, this.icon});

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
}

/// Percorso: i passi precedenti sono link, l'ultimo è la pagina corrente.
/// Va a capo se non c'è spazio.
class NcBreadcrumbs extends StatelessWidget {
  const NcBreadcrumbs({super.key, required this.items});

  final List<NcBreadcrumb> items;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Semantics(
      container: true,
      label: context.ncStrings.breadcrumbs,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: NcSpacing.xs,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: NcSpacing.xs),
                child: Icon(Icons.chevron_right_rounded, size: 16, color: NcColors.textFaint.withValues(alpha: 0.8)),
              ),
            i == items.length - 1
                ? _Crumb(item: items[i], current: true, style: nc.typography.label.copyWith(fontSize: 13, color: NcColors.text))
                : _Crumb(item: items[i], current: false, style: nc.typography.label.copyWith(fontSize: 13, color: NcColors.textMuted)),
          ],
        ],
      ),
    );
  }
}

class _Crumb extends StatefulWidget {
  const _Crumb({required this.item, required this.current, required this.style});

  final NcBreadcrumb item;
  final bool current;
  final TextStyle style;

  @override
  State<_Crumb> createState() => _CrumbState();
}

class _CrumbState extends State<_Crumb> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final clickable = !widget.current && widget.item.onTap != null;
    final color = _hover && clickable ? nc.primary : widget.style.color;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.item.icon != null) ...[Icon(widget.item.icon, size: 15, color: color), const SizedBox(width: 4)],
        Text(
          widget.item.label.toUpperCase(),
          style: widget.style.copyWith(color: color, decoration: _hover && clickable ? TextDecoration.underline : null, decorationColor: color),
        ),
      ],
    );
    if (!clickable) return content;
    return Semantics(
      link: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(onTap: widget.item.onTap, child: content),
      ),
    );
  }
}
