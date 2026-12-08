import 'package:flutter/material.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';
import 'nc_app_bar.dart';
import 'nc_button.dart';
import 'nc_overlays.dart';

/// Nomi usati da calendario e campo data. Default italiani, sostituibili.
class NcDateNames {
  const NcDateNames({
    this.months = const [
      'Gennaio', 'Febbraio', 'Marzo', 'Aprile', 'Maggio', 'Giugno',
      'Luglio', 'Agosto', 'Settembre', 'Ottobre', 'Novembre', 'Dicembre',
    ],
    this.weekdays = const ['L', 'M', 'M', 'G', 'V', 'S', 'D'],
  });

  /// 12 nomi, da gennaio a dicembre.
  final List<String> months;

  /// Iniziali da lunedì a domenica.
  final List<String> weekdays;

  static const italian = NcDateNames();
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
bool _sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

/// Formato breve gg/mm/aaaa.
String ncFormatDate(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

/// Calendario mensile: settimana da lunedì, giorno scelto pieno primario,
/// oggi bordato, giorni fuori intervallo attenuati e non selezionabili.
class NcCalendar extends StatefulWidget {
  NcCalendar({
    super.key,
    required this.selected,
    required this.onChanged,
    DateTime? firstDate,
    DateTime? lastDate,
    this.names,
  })  : firstDate = firstDate ?? DateTime(1900),
        lastDate = lastDate ?? DateTime(2100, 12, 31);

  final DateTime? selected;
  final ValueChanged<DateTime> onChanged;
  final DateTime firstDate;
  final DateTime lastDate;

  /// Null = mesi e giorni da NcStrings.
  final NcDateNames? names;

  @override
  State<NcCalendar> createState() => _NcCalendarState();
}

class _NcCalendarState extends State<NcCalendar> {
  late DateTime _month = DateTime((widget.selected ?? DateTime.now()).year, (widget.selected ?? DateTime.now()).month);

  bool get _canPrev => DateTime(_month.year, _month.month).isAfter(DateTime(widget.firstDate.year, widget.firstDate.month));
  bool get _canNext => DateTime(_month.year, _month.month).isBefore(DateTime(widget.lastDate.year, widget.lastDate.month));

  void _shift(int months) => setState(() => _month = DateTime(_month.year, _month.month + months));

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final today = _day(DateTime.now());
    final names = widget.names ?? NcDateNames(months: context.ncStrings.months, weekdays: context.ncStrings.weekdays);
    final first = DateTime(_month.year, _month.month);
    final leading = (first.weekday + 6) % 7; // 0 = lunedì
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final cells = ((leading + daysInMonth) / 7).ceil() * 7;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            NcIconButton(icon: Icons.chevron_left_rounded, tooltip: context.ncStrings.previousMonth, onPressed: _canPrev ? () => _shift(-1) : null),
            Expanded(
              child: Text(
                '${names.months[_month.month - 1]} ${_month.year}'.toUpperCase(),
                textAlign: TextAlign.center,
                style: nc.typography.title.copyWith(fontSize: 20),
              ),
            ),
            NcIconButton(icon: Icons.chevron_right_rounded, tooltip: context.ncStrings.nextMonth, onPressed: _canNext ? () => _shift(1) : null),
          ],
        ),
        const SizedBox(height: NcSpacing.md),
        Row(
          children: [
            for (final w in names.weekdays)
              Expanded(
                child: Center(child: Text(w, style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textFaint))),
              ),
          ],
        ),
        const SizedBox(height: NcSpacing.sm),
        for (var row = 0; row < cells ~/ 7; row++)
          Row(
            children: [
              for (var col = 0; col < 7; col++)
                Expanded(
                  child: Builder(builder: (context) {
                    final dayNum = row * 7 + col - leading + 1;
                    if (dayNum < 1 || dayNum > daysInMonth) return const SizedBox(height: 40);
                    final date = DateTime(_month.year, _month.month, dayNum);
                    final enabled = !date.isBefore(_day(widget.firstDate)) && !date.isAfter(_day(widget.lastDate));
                    return _DayCell(
                      day: dayNum,
                      selected: widget.selected != null && _sameDay(date, widget.selected!),
                      today: _sameDay(date, today),
                      enabled: enabled,
                      onTap: () => widget.onChanged(date),
                    );
                  }),
                ),
            ],
          ),
      ],
    );
  }
}

class _DayCell extends StatefulWidget {
  const _DayCell({required this.day, required this.selected, required this.today, required this.enabled, required this.onTap});

  final int day;
  final bool selected;
  final bool today;
  final bool enabled;
  final VoidCallback onTap;

  @override
  State<_DayCell> createState() => _DayCellState();
}

class _DayCellState extends State<_DayCell> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final fg = widget.selected
        ? nc.onPrimary
        : !widget.enabled
            ? NcColors.textFaint.withValues(alpha: 0.5)
            : NcColors.text;
    return Semantics(
      button: true,
      selected: widget.selected,
      enabled: widget.enabled,
      child: MouseRegion(
        cursor: widget.enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.enabled ? widget.onTap : null,
          child: AnimatedContainer(
            duration: NcMotion.fast,
            height: 38,
            margin: const EdgeInsets.all(1),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: widget.selected ? nc.primary : (_hover && widget.enabled ? nc.raised : Colors.transparent),
              borderRadius: NcRadii.smAll,
              border: widget.today && !widget.selected ? Border.all(color: nc.primary) : null,
            ),
            child: Text(
              '${widget.day}',
              style: nc.typography.body.copyWith(
                color: fg,
                fontSize: 14,
                fontWeight: widget.selected || widget.today ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Apre il calendario in un [NcDialog]. Restituisce la data o null.
Future<DateTime?> showNcDatePicker(
  BuildContext context, {
  DateTime? initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
  String? title,
  String? confirmLabel,
  String? cancelLabel,
  NcDateNames? names,
}) {
  return showNcDialog<DateTime>(
    context,
    builder: (ctx) {
      var picked = initialDate;
      return StatefulBuilder(
        builder: (ctx, setState) => NcDialog(
          title: title ?? ctx.ncStrings.pickDate,
          maxWidth: 380,
          content: NcCalendar(
            selected: picked,
            firstDate: firstDate,
            lastDate: lastDate,
            names: names,
            onChanged: (d) => setState(() => picked = d),
          ),
          actions: [
            NcButton(label: confirmLabel ?? ctx.ncStrings.confirm, expand: true, onPressed: picked == null ? null : () => Navigator.of(ctx).pop(picked)),
            NcButton(label: cancelLabel ?? ctx.ncStrings.cancel, expand: true, variant: NcButtonVariant.secondary, onPressed: () => Navigator.of(ctx).pop()),
          ],
        ),
      );
    },
  );
}

/// Campo data: sembra un input, al tocco apre [showNcDatePicker].
class NcDateField extends StatefulWidget {
  const NcDateField({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.firstDate,
    this.lastDate,
    this.format = ncFormatDate,
  });

  final DateTime? value;
  final ValueChanged<DateTime>? onChanged;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String Function(DateTime) format;

  @override
  State<NcDateField> createState() => _NcDateFieldState();
}

class _NcDateFieldState extends State<NcDateField> {
  bool _hover = false;
  bool _open = false;

  Future<void> _pick() async {
    setState(() => _open = true);
    final d = await showNcDatePicker(
      context,
      initialDate: widget.value,
      firstDate: widget.firstDate,
      lastDate: widget.lastDate,
      title: widget.label,
    );
    if (!mounted) return;
    setState(() => _open = false);
    if (d != null) widget.onChanged?.call(d);
  }

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    final enabled = widget.onChanged != null;
    final hasError = widget.errorText != null;
    final active = _open || hasError;
    final accent = hasError ? NcColors.danger : nc.primary;

    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.label != null) ...[
            Text(widget.label!.toUpperCase(), style: nc.typography.label.copyWith(fontSize: 12, color: hasError ? NcColors.danger : NcColors.textMuted)),
            const SizedBox(height: NcSpacing.sm),
          ],
          Semantics(
            button: true,
            label: widget.label,
            value: widget.value == null ? null : widget.format(widget.value!),
            child: MouseRegion(
              cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
              onEnter: (_) => setState(() => _hover = true),
              onExit: (_) => setState(() => _hover = false),
              child: GestureDetector(
                onTap: enabled ? _pick : null,
                child: AnimatedContainer(
                  duration: NcMotion.fast,
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: NcSpacing.lg),
                  decoration: BoxDecoration(
                    color: nc.raised,
                    borderRadius: NcRadii.smAll,
                    border: Border.all(color: active ? accent : (_hover && enabled ? NcColors.textFaint : nc.line), width: active ? 2 : 1),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.calendar_today_outlined, size: 18, color: _open ? accent : NcColors.textFaint),
                      const SizedBox(width: NcSpacing.md),
                      Expanded(
                        child: Text(
                          widget.value == null ? (widget.hint ?? context.ncStrings.dateHint) : widget.format(widget.value!),
                          style: nc.typography.body.copyWith(fontSize: 15, color: widget.value == null ? NcColors.textFaint : NcColors.text),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (hasError || widget.helperText != null) ...[
            const SizedBox(height: NcSpacing.sm),
            Text(widget.errorText ?? widget.helperText!, style: nc.typography.caption.copyWith(color: hasError ? NcColors.danger : NcColors.textMuted)),
          ],
        ],
      ),
    );
  }
}
