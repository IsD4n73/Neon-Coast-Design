import 'package:flutter/material.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';

/// Bottone quadrato con sola icona, per barre e toolbar.
class NcIconButton extends StatefulWidget {
  const NcIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.size = 40,
    this.bordered = false,
    this.badge = false,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final double size;
  /// Bordo e fondo sempre visibili (non solo al passaggio del mouse).
  final bool bordered;

  /// Mostra un piccolo rombo dorato in alto a destra (es. notifiche nuove).
  final bool badge;

  @override
  State<NcIconButton> createState() => _NcIconButtonState();
}

class _NcIconButtonState extends State<NcIconButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final enabled = widget.onPressed != null;
    Widget button = MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: NcMotion.fast,
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: _hover && enabled ? nc.raised : (widget.bordered ? nc.surface : Colors.transparent),
            borderRadius: NcRadii.smAll,
            border: widget.bordered || _hover ? Border.all(color: nc.line) : null,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(widget.icon, size: widget.size * 0.5, color: enabled ? NcColors.text : NcColors.textFaint),
              if (widget.badge)
                Positioned(
                  top: widget.size * 0.18,
                  right: widget.size * 0.18,
                  child: Transform.rotate(angle: 0.785398, child: Container(width: 7, height: 7, color: nc.accent)),
                ),
            ],
          ),
        ),
      ),
    );
    if (widget.tooltip != null) button = Tooltip(message: widget.tooltip!, child: button);
    return Semantics(button: true, label: widget.tooltip, child: button);
  }
}

/// Barra superiore: freccia indietro automatica, titolo (o marchio), azioni.
class NcAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NcAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.actions = const [],
    this.automaticallyImplyLeading = true,
    this.height = 60,
    this.transparent = false,
  });

  final String? title;

  /// Alternativa a [title], ad esempio un NcBrandMark.
  final Widget? titleWidget;
  final Widget? leading;
  final List<Widget> actions;
  /// Mostra da sola la freccia indietro se la pagina può tornare indietro.
  final bool automaticallyImplyLeading;
  final double height;

  /// Senza fondo né bordo: per stare sopra un'illustrazione.
  final bool transparent;

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final canPop = ModalRoute.of(context)?.canPop ?? false;
    final lead = leading ??
        (automaticallyImplyLeading && canPop
            ? NcIconButton(icon: Icons.arrow_back_rounded, tooltip: context.ncStrings.back, onPressed: () => Navigator.of(context).maybePop())
            : null);

    return Container(
      decoration: BoxDecoration(
        color: transparent ? Colors.transparent : nc.surface,
        border: transparent ? null : Border(bottom: BorderSide(color: nc.line)),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: NcSpacing.md),
            child: Row(
              children: [
                if (lead != null) ...[lead, const SizedBox(width: NcSpacing.sm)] else const SizedBox(width: NcSpacing.xs),
                Expanded(
                  child: titleWidget ??
                      (title == null
                          ? const SizedBox()
                          : Text(title!.toUpperCase(), overflow: TextOverflow.ellipsis, style: nc.typography.title.copyWith(fontSize: 22))),
                ),
                for (final a in actions) Padding(padding: const EdgeInsets.only(left: NcSpacing.xs), child: a),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
