import 'package:flutter/material.dart';

import '../theme/nc_strings.dart';
import '../theme/nc_theme.dart';
import '../tokens/nc_colors.dart';
import '../tokens/nc_spacing.dart';
import 'nc_date_picker.dart';
import 'nc_select.dart';
import 'nc_selection.dart';
import 'nc_text_field.dart';

// I validator non hanno un BuildContext: per "campo obbligatorio" restituiamo
// un segnaposto e lo traduciamo con NcStrings al momento di disegnare, così
// il messaggio segue la lingua corrente anche se cambia dopo la validazione.
const _kRequired = '\u0000nc-required';

String? _resolve(BuildContext context, String? error) => error == _kRequired ? context.ncStrings.requiredField : error;

FormFieldValidator<T> _withRequired<T>(bool isRequired, bool Function(T? v) isEmpty, FormFieldValidator<T>? validator) =>
    (v) => isRequired && isEmpty(v) ? _kRequired : validator?.call(v);

/// Validatori pronti. Il messaggio lo passi tu, così arriva dalle tue
/// traduzioni o da dove preferisci.
abstract final class NcValidators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static FormFieldValidator<String> email(String message) =>
      (v) => v == null || v.trim().isEmpty || _email.hasMatch(v.trim()) ? null : message;

  static FormFieldValidator<String> minLength(int min, String message) =>
      (v) => v == null || v.isEmpty || v.trim().length >= min ? null : message;

  static FormFieldValidator<String> pattern(RegExp re, String message) =>
      (v) => v == null || v.isEmpty || re.hasMatch(v) ? null : message;

  /// Restituisce il primo errore trovato.
  static FormFieldValidator<T> compose<T>(List<FormFieldValidator<T>> validators) => (v) {
        for (final f in validators) {
          final e = f(v);
          if (e != null) return e;
        }
        return null;
      };
}

/// [NcTextField] dentro un `Form`: validazione, `onSaved`, `reset`.
class NcTextFormField extends FormField<String> {
  NcTextFormField({
    super.key,
    this.controller,
    String? initialValue,
    String? label,
    String? hint,
    String? helperText,
    IconData? icon,
    bool obscure = false,
    TextInputType? keyboardType,
    bool isRequired = false,
    FormFieldValidator<String>? validator,
    super.onSaved,
    super.autovalidateMode,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
  }) : super(
          initialValue: controller?.text ?? initialValue ?? '',
          validator: _withRequired<String>(isRequired, (v) => v == null || v.trim().isEmpty, validator),
          builder: (field) {
            final state = field as _NcTextFormFieldState;
            return NcTextField(
              controller: state._effective,
              label: label,
              hint: hint,
              helperText: helperText,
              icon: icon,
              obscure: obscure,
              keyboardType: keyboardType,
              errorText: _resolve(field.context, field.errorText),
              onChanged: onChanged,
              onSubmitted: onSubmitted,
            );
          },
        );

  final TextEditingController? controller;

  @override
  FormFieldState<String> createState() => _NcTextFormFieldState();
}

class _NcTextFormFieldState extends FormFieldState<String> {
  TextEditingController? _own;

  NcTextFormField get _field => widget as NcTextFormField;
  TextEditingController get _effective => _field.controller ?? _own!;

  @override
  void initState() {
    super.initState();
    if (_field.controller == null) _own = TextEditingController(text: widget.initialValue);
    _effective.addListener(_sync);
  }

  @override
  void didUpdateWidget(NcTextFormField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != _field.controller) {
      (oldWidget.controller ?? _own)?.removeListener(_sync);
      if (_field.controller == null) {
        _own ??= TextEditingController(text: oldWidget.controller?.text);
      }
      _effective.addListener(_sync);
    }
  }

  void _sync() {
    if (_effective.text != value) didChange(_effective.text);
  }

  @override
  void reset() {
    _effective.text = widget.initialValue ?? '';
    super.reset();
  }

  @override
  void dispose() {
    _effective.removeListener(_sync);
    _own?.dispose();
    super.dispose();
  }
}

/// [NcSelect] dentro un `Form`.
class NcSelectFormField<T> extends FormField<T> {
  NcSelectFormField({
    super.key,
    required List<NcSelectItem<T>> items,
    super.initialValue,
    String? label,
    String? hint,
    String? helperText,
    IconData? icon,
    bool isRequired = false,
    FormFieldValidator<T>? validator,
    super.onSaved,
    super.autovalidateMode,
    ValueChanged<T>? onChanged,
  }) : super(
          validator: _withRequired<T>(isRequired, (v) => v == null, validator),
          builder: (field) => NcSelect<T>(
            items: items,
            value: field.value,
            label: label,
            hint: hint,
            helperText: helperText,
            icon: icon,
            errorText: _resolve(field.context, field.errorText),
            onChanged: (v) {
              field.didChange(v);
              onChanged?.call(v);
            },
          ),
        );
}

/// [NcDateField] dentro un `Form`.
class NcDateFormField extends FormField<DateTime> {
  NcDateFormField({
    super.key,
    super.initialValue,
    String? label,
    String? hint,
    String? helperText,
    DateTime? firstDate,
    DateTime? lastDate,
    bool isRequired = false,
    FormFieldValidator<DateTime>? validator,
    super.onSaved,
    super.autovalidateMode,
    ValueChanged<DateTime>? onChanged,
  }) : super(
          validator: _withRequired<DateTime>(isRequired, (v) => v == null, validator),
          builder: (field) => NcDateField(
            value: field.value,
            label: label,
            hint: hint,
            helperText: helperText,
            firstDate: firstDate,
            lastDate: lastDate,
            errorText: _resolve(field.context, field.errorText),
            onChanged: (d) {
              field.didChange(d);
              onChanged?.call(d);
            },
          ),
        );
}

/// [NcCheckbox] dentro un `Form`. Con [isRequired] dev'essere spuntata
/// (es. accettazione dei termini).
class NcCheckboxFormField extends FormField<bool> {
  NcCheckboxFormField({
    super.key,
    bool initialValue = false,
    required String label,
    String? description,
    bool isRequired = false,
    FormFieldValidator<bool>? validator,
    super.onSaved,
    super.autovalidateMode,
    ValueChanged<bool>? onChanged,
  }) : super(
          initialValue: initialValue,
          validator: _withRequired<bool>(isRequired, (v) => v != true, validator),
          builder: (field) {
            final nc = field.context.nc;
            final error = _resolve(field.context, field.errorText);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                NcCheckbox(
                  value: field.value ?? false,
                  label: label,
                  description: description,
                  onChanged: (v) {
                    field.didChange(v);
                    onChanged?.call(v);
                  },
                ),
                if (error != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 32, bottom: NcSpacing.xs),
                    child: Text(error, style: nc.typography.caption.copyWith(color: NcColors.danger)),
                  ),
              ],
            );
          },
        );
}
