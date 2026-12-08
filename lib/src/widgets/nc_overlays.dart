import 'package:flutter/material.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';
import 'nc_brand.dart';
import 'nc_button.dart';
import 'nc_card.dart';

/// Finestra di dialogo: pannello con barra d'accento, titolo condensato,
/// messaggio e azioni. Di solito si apre con [showNcDialog] o [showNcConfirm].
class NcDialog extends StatelessWidget {
  const NcDialog({
    super.key,
    required this.title,
    this.kicker,
    this.message,
    this.content,
    this.actions = const [],
    this.accentColor,
    this.maxWidth = 420,
  });

  final String title;
  final String? kicker;
  final String? message;
  /// Contenuto libero sotto il messaggio (es. un calendario, un form).
  final Widget? content;

  /// Bottoni in fondo; impilati a tutta larghezza.
  final List<Widget> actions;
  final Color? accentColor;
  /// Larghezza massima del dialogo.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(NcSpacing.xl),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Material(
            type: MaterialType.transparency,
            child: NcCard(
              accentTop: true,
              accentColor: accentColor,
              padding: const EdgeInsets.all(NcSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (kicker != null) ...[
                    Align(alignment: Alignment.centerLeft, child: NcBrandMark(label: kicker!, size: 12)),
                    const SizedBox(height: NcSpacing.md),
                  ],
                  Text(title.toUpperCase(), style: nc.typography.title.copyWith(fontSize: 28)),
                  if (message != null) ...[
                    const SizedBox(height: NcSpacing.sm),
                    Text(message!, style: nc.typography.body),
                  ],
                  if (content != null) ...[
                    const SizedBox(height: NcSpacing.lg),
                    content!,
                  ],
                  if (actions.isNotEmpty) ...[
                    const SizedBox(height: NcSpacing.xl),
                    for (var i = 0; i < actions.length; i++) ...[
                      if (i > 0) const SizedBox(height: NcSpacing.sm),
                      actions[i],
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Apre un [NcDialog] con dissolvenza e leggero zoom.
Future<T?> showNcDialog<T>(BuildContext context, {required WidgetBuilder builder, bool dismissible = true}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: dismissible,
    barrierLabel: context.ncStrings.close,
    barrierColor: const Color(0xB3080912),
    transitionDuration: NcMotion.normal,
    pageBuilder: (ctx, _, _) => builder(ctx),
    transitionBuilder: (ctx, anim, _, child) {
      final curved = CurvedAnimation(parent: anim, curve: NcMotion.smooth);
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(scale: Tween(begin: 0.96, end: 1.0).animate(curved), child: child),
      );
    },
  );
}

/// Conferma sì/no. Restituisce `true` se l'utente conferma.
Future<bool> showNcConfirm(
  BuildContext context, {
  required String title,
  String? message,
  String? kicker,
  String? confirmLabel,
  String? cancelLabel,
  bool destructive = false,
}) async {
  final result = await showNcDialog<bool>(
    context,
    builder: (ctx) => NcDialog(
      title: title,
      kicker: kicker,
      message: message,
      accentColor: destructive ? NcColors.danger : null,
      actions: [
        NcButton(
          label: confirmLabel ?? ctx.ncStrings.confirm,
          expand: true,
          variant: destructive ? NcButtonVariant.danger : NcButtonVariant.primary,
          onPressed: () => Navigator.of(ctx).pop(true),
        ),
        NcButton(
          label: cancelLabel ?? ctx.ncStrings.cancel,
          expand: true,
          variant: NcButtonVariant.secondary,
          onPressed: () => Navigator.of(ctx).pop(false),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Pannello che sale dal basso, con maniglia e titolo opzionale.
Future<T?> showNcBottomSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  String? title,
  bool scrollable = false,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: scrollable,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0xB3080912),
    builder: (ctx) {
      final nc = ctx.nc;
      return Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Container(
            decoration: BoxDecoration(
              color: nc.surface,
              border: Border(top: BorderSide(color: nc.primary, width: 3)),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(NcSpacing.xl, NcSpacing.md, NcSpacing.xl, NcSpacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(child: Container(width: 40, height: 4, color: nc.line)),
                    const SizedBox(height: NcSpacing.lg),
                    if (title != null) ...[
                      Text(title.toUpperCase(), style: nc.typography.title),
                      const SizedBox(height: NcSpacing.lg),
                    ],
                    Flexible(child: builder(ctx)),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
