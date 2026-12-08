import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Una voce di [NcSelect].
class NcSelectItem<T> {
  const NcSelectItem({required this.value, required this.label, this.icon, this.description});

  /// Valore restituito da onChanged quando si sceglie questa voce.
  final T value;

  /// Testo della voce, mostrato anche nel campo quando è scelta.
  final String label;
  final IconData? icon;
  final String? description;
}

/// Pannello a tendina ancorato sotto un campo, largo quanto il campo.
/// Usato da [NcSelect] e [NcSearchField].
class _DropdownPanel extends StatelessWidget {
  const _DropdownPanel({
    required this.link,
    required this.width,
    required this.child,
    this.alignRight = false,
    this.accentTop = false,
  });

  final LayerLink link;
  final double width;
  static const double maxHeight = 280;
  final Widget child;

  /// Allinea il bordo destro del pannello a quello del bersaglio.
  final bool alignRight;

  /// Barra primaria in alto, come nelle card.
  final bool accentTop;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final anchor = alignRight ? Alignment.topRight : Alignment.topLeft;
    return CompositedTransformFollower(
      link: link,
      targetAnchor: alignRight ? Alignment.bottomRight : Alignment.bottomLeft,
      followerAnchor: anchor,
      offset: const Offset(0, NcSpacing.xs),
      child: Align(
        alignment: anchor,
        child: SizedBox(
          width: width,
          child: Material(
            type: MaterialType.transparency,
            child: Container(
              constraints: BoxConstraints(maxHeight: maxHeight),
              decoration: BoxDecoration(
                color: nc.surface,
                borderRadius: NcRadii.smAll,
                border: Border.all(color: nc.line),
                boxShadow: const [BoxShadow(color: Color(0x80000000), blurRadius: 24, offset: Offset(0, 12))],
              ),
              child: ClipRRect(
                borderRadius: NcRadii.smAll,
                child: accentTop
                    ? Stack(
                        children: [
                          child,
                          Positioned(top: 0, left: 0, right: 0, height: 3, child: ColoredBox(color: nc.primary)),
                        ],
                      )
                    : child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Riga di un menu: icona, testo, descrizione; la voce selezionata ha la
/// barra primaria a sinistra e la spunta.
class _MenuRow extends StatefulWidget {
  const _MenuRow({required this.label, required this.onTap, this.icon, this.description, this.selected = false, this.color});

  final String label;
  final IconData? icon;
  final String? description;
  final bool selected;
  final VoidCallback onTap;

  /// Colore di testo e icona (es. rosso per azioni distruttive).
  final Color? color;

  @override
  State<_MenuRow> createState() => _MenuRowState();
}

class _MenuRowState extends State<_MenuRow> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.fromLTRB(NcSpacing.md + 3, NcSpacing.md, NcSpacing.md, NcSpacing.md),
          decoration: BoxDecoration(
            color: _hover ? nc.raised : Colors.transparent,
            border: Border(left: BorderSide(color: widget.selected ? nc.primary : Colors.transparent, width: 3)),
          ),
          child: Row(
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 18, color: widget.color ?? (widget.selected ? nc.primary : NcColors.textMuted)),
                const SizedBox(width: NcSpacing.md),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.label, style: nc.typography.body.copyWith(
                      fontSize: 15,
                      color: widget.color ?? NcColors.text,
                      fontWeight: widget.selected ? FontWeight.w600 : FontWeight.w400,
                    )),
                    if (widget.description != null) Text(widget.description!, style: nc.typography.caption),
                  ],
                ),
              ),
              if (widget.selected) Icon(Icons.check_rounded, size: 18, color: nc.primary),
            ],
          ),
        ),
      ),
    );
  }
}

/// Menu a tendina squadrato.
class NcSelect<T> extends StatefulWidget {
  const NcSelect({
    super.key,
    required this.items,
    required this.value,
    required this.onChanged,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.icon,
  });

  final List<NcSelectItem<T>> items;
  final T? value;
  final ValueChanged<T>? onChanged;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final IconData? icon;

  @override
  State<NcSelect<T>> createState() => _NcSelectState<T>();
}

class _NcSelectState<T> extends State<NcSelect<T>> {
  final _link = LayerLink();
  final _portal = OverlayPortalController();
  final _focus = FocusNode();
  bool _hover = false;

  bool get _open => _portal.isShowing;
  bool get _enabled => widget.onChanged != null;

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  void _toggle() {
    if (!_enabled) return;
    setState(() => _open ? _portal.hide() : _portal.show());
    if (_open) _focus.requestFocus();
  }

  void _close() {
    if (_open) setState(_portal.hide);
  }

  void _pick(T value) {
    widget.onChanged?.call(value);
    _close();
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final hasError = widget.errorText != null;
    final selected = widget.items.where((i) => i.value == widget.value).firstOrNull;
    final active = _open || hasError;
    final accent = hasError ? NcColors.danger : nc.primary;

    return Opacity(
      opacity: _enabled ? 1 : 0.45,
      child: Column(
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
          LayoutBuilder(
            builder: (context, constraints) => TapRegion(
              groupId: _link,
              onTapOutside: (_) => _close(),
              child: OverlayPortal(
                controller: _portal,
                overlayChildBuilder: (_) => TapRegion(
                  groupId: _link,
                  child: _DropdownPanel(
                    link: _link,
                    width: constraints.maxWidth,
                    child: ListView(
                      padding: const EdgeInsets.symmetric(vertical: NcSpacing.xs),
                      shrinkWrap: true,
                      children: [
                        for (final item in widget.items)
                          _MenuRow(
                            label: item.label,
                            icon: item.icon,
                            description: item.description,
                            selected: item.value == widget.value,
                            onTap: () => _pick(item.value),
                          ),
                      ],
                    ),
                  ),
                ),
                child: CompositedTransformTarget(
                  link: _link,
                  child: Focus(
                    focusNode: _focus,
                    // Esc chiude la tendina.
                    onKeyEvent: (node, event) {
                      if (_open && event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.escape) {
                        _close();
                        return KeyEventResult.handled;
                      }
                      return KeyEventResult.ignored;
                    },
                    child: MouseRegion(
                      cursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
                      onEnter: (_) => setState(() => _hover = true),
                      onExit: (_) => setState(() => _hover = false),
                      child: GestureDetector(
                        onTap: _toggle,
                        child: AnimatedContainer(
                          duration: NcMotion.fast,
                          height: 52,
                          padding: const EdgeInsets.symmetric(horizontal: NcSpacing.lg),
                          decoration: BoxDecoration(
                            color: nc.raised,
                            borderRadius: NcRadii.smAll,
                            border: Border.all(
                              color: active ? accent : (_hover && _enabled ? NcColors.textFaint : nc.line),
                              width: active ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              if (widget.icon != null || selected?.icon != null) ...[
                                Icon(selected?.icon ?? widget.icon, size: 19, color: _open ? accent : NcColors.textFaint),
                                const SizedBox(width: NcSpacing.md),
                              ],
                              Expanded(
                                child: Text(
                                  selected?.label ?? widget.hint ?? context.ncStrings.selectHint,
                                  overflow: TextOverflow.ellipsis,
                                  style: nc.typography.body.copyWith(
                                    fontSize: 15,
                                    color: selected == null ? NcColors.textFaint : NcColors.text,
                                  ),
                                ),
                              ),
                              AnimatedRotation(
                                turns: _open ? 0.5 : 0,
                                duration: NcMotion.fast,
                                child: Icon(Icons.expand_more_rounded, color: _open ? accent : NcColors.textMuted),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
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
      ),
    );
  }
}

/// Campo di ricerca: icona lente, pulsante per svuotare e, se passati,
/// suggerimenti filtrati in una tendina sotto il campo.
class NcSearchField extends StatefulWidget {
  const NcSearchField({
    super.key,
    this.controller,
    this.hint,
    this.onChanged,
    this.onSubmitted,
    this.suggestions = const [],
    this.onSuggestionSelected,
    this.maxSuggestions = 6,
  });

  final TextEditingController? controller;
  final String? hint;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Elenco completo: il campo mostra quelli che contengono il testo digitato.
  final List<String> suggestions;
  final ValueChanged<String>? onSuggestionSelected;
  final int maxSuggestions;

  @override
  State<NcSearchField> createState() => _NcSearchFieldState();
}

class _NcSearchFieldState extends State<NcSearchField> {
  late final TextEditingController _controller = widget.controller ?? TextEditingController();
  final _focus = FocusNode();
  final _link = LayerLink();
  final _portal = OverlayPortalController();

  @override
  void initState() {
    super.initState();
    _focus.addListener(_sync);
    _controller.addListener(_sync);
  }

  @override
  void dispose() {
    _controller.removeListener(_sync);
    if (widget.controller == null) _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  List<String> get _matches {
    final q = _controller.text.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return widget.suggestions.where((s) => s.toLowerCase().contains(q)).take(widget.maxSuggestions).toList();
  }

  void _sync() {
    final show = _focus.hasFocus && _matches.isNotEmpty;
    if (show && !_portal.isShowing) _portal.show();
    if (!show && _portal.isShowing) _portal.hide();
    setState(() {});
  }

  void _select(String s) {
    _controller.text = s;
    _controller.selection = TextSelection.collapsed(offset: s.length);
    widget.onChanged?.call(s);
    widget.onSuggestionSelected?.call(s);
    _focus.unfocus();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged?.call('');
    _focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final focused = _focus.hasFocus;
    final q = _controller.text.trim();

    return LayoutBuilder(
      builder: (context, constraints) => TapRegion(
        groupId: _link,
        onTapOutside: (_) => _focus.unfocus(),
        child: OverlayPortal(
          controller: _portal,
          overlayChildBuilder: (_) => TapRegion(
            groupId: _link,
            child: _DropdownPanel(
              link: _link,
              width: constraints.maxWidth,
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: NcSpacing.xs),
                shrinkWrap: true,
                children: [
                  for (final s in _matches) _MenuRow(label: s, icon: Icons.north_west_rounded, onTap: () => _select(s)),
                ],
              ),
            ),
          ),
          child: CompositedTransformTarget(
            link: _link,
            child: AnimatedContainer(
              duration: NcMotion.fast,
              decoration: BoxDecoration(
                color: nc.raised,
                borderRadius: NcRadii.smAll,
                border: Border.all(color: focused ? nc.primary : nc.line, width: focused ? 2 : 1),
              ),
              child: TextField(
                controller: _controller,
                focusNode: _focus,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                textInputAction: TextInputAction.search,
                cursorColor: nc.primary,
                style: nc.typography.body.copyWith(color: NcColors.text, fontSize: 15),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: widget.hint ?? context.ncStrings.searchHint,
                  hintStyle: nc.typography.body.copyWith(color: NcColors.textFaint, fontSize: 15),
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search_rounded, size: 20, color: focused ? nc.primary : NcColors.textFaint),
                  suffixIcon: q.isEmpty
                      ? null
                      : IconButton(
                          tooltip: context.ncStrings.clear,
                          icon: const Icon(Icons.close_rounded, size: 18, color: NcColors.textMuted),
                          onPressed: _clear,
                        ),
                  contentPadding: EdgeInsets.symmetric(vertical: NcSpacing.lg - (focused ? 1 : 0)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Suggerimento al passaggio del mouse (o pressione lunga), nello stile
/// del sistema: pannello scuro con bordo primario e testo chiaro.
class NcTooltip extends StatelessWidget {
  const NcTooltip({super.key, required this.message, required this.child, this.preferBelow = false});

  final String message;
  final Widget child;
  final bool preferBelow;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Tooltip(
      message: message,
      preferBelow: preferBelow,
      waitDuration: const Duration(milliseconds: 350),
      padding: const EdgeInsets.symmetric(horizontal: NcSpacing.md, vertical: NcSpacing.sm),
      decoration: BoxDecoration(
        color: nc.surface,
        borderRadius: NcRadii.smAll,
        border: Border.all(color: nc.primary),
        boxShadow: const [BoxShadow(color: Color(0x80000000), blurRadius: 12, offset: Offset(0, 6))],
      ),
      textStyle: nc.typography.body.copyWith(color: NcColors.text, fontSize: 13),
      child: child,
    );
  }
}

/// Voce di [NcPopoverMenu].
class NcMenuItem {
  const NcMenuItem({required this.label, required this.onTap, this.icon, this.destructive = false});

  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  /// Mostra la voce in rosso (es. "Elimina").
  final bool destructive;
}

/// Menu contestuale che si apre sotto [anchor] al tocco. Pannello con
/// barra rosa in alto; si chiude scegliendo una voce, toccando fuori o con Esc.
class NcPopoverMenu extends StatefulWidget {
  const NcPopoverMenu({super.key, required this.items, required this.anchor, this.width = 220, this.alignRight = true});

  final List<NcMenuItem> items;

  /// Il widget che apre il menu (es. un NcIconButton con onPressed vuoto).
  final Widget anchor;

  /// Larghezza del menu.
  final double width;

  /// Allinea il bordo destro del menu a quello dell'ancora.
  final bool alignRight;

  @override
  State<NcPopoverMenu> createState() => _NcPopoverMenuState();
}

class _NcPopoverMenuState extends State<NcPopoverMenu> {
  final _link = LayerLink();
  final _portal = OverlayPortalController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _portal.isShowing ? _portal.hide() : _portal.show());
    if (_portal.isShowing) _focus.requestFocus();
  }

  void _close() {
    if (_portal.isShowing) setState(_portal.hide);
  }

  @override
  Widget build(BuildContext context) {
    return TapRegion(
      groupId: _link,
      onTapOutside: (_) => _close(),
      child: OverlayPortal(
        controller: _portal,
        overlayChildBuilder: (_) => TapRegion(
          groupId: _link,
          child: _DropdownPanel(
            link: _link,
            width: widget.width,
            alignRight: widget.alignRight,
            accentTop: true,
            child: ListView(
              padding: const EdgeInsets.only(top: NcSpacing.xs + 3, bottom: NcSpacing.xs),
              shrinkWrap: true,
              children: [
                for (final item in widget.items)
                  _MenuRow(
                    label: item.label,
                    icon: item.icon,
                    color: item.destructive ? NcColors.danger : null,
                    onTap: () {
                      _close();
                      item.onTap();
                    },
                  ),
              ],
            ),
          ),
        ),
        child: CompositedTransformTarget(
          link: _link,
          child: Focus(
            focusNode: _focus,
            onKeyEvent: (node, event) {
              if (_portal.isShowing && event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.escape) {
                _close();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            // Intercetta il tocco sull'ancora prima del suo onPressed.
            child: Listener(
              behavior: HitTestBehavior.translucent,
              onPointerUp: (_) => _toggle(),
              child: Semantics(button: true, expanded: _portal.isShowing, child: widget.anchor),
            ),
          ),
        ),
      ),
    );
  }
}
