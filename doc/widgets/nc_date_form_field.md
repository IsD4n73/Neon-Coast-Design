# NcDateFormField

> Form · `lib/src/widgets/nc_form_fields.dart` · [indice](../README.md) · [English](../en/widgets/nc_date_form_field.md)

`NcDateField` dentro un `Form`.

### Esempio
```dart
NcDateFormField(
  label: 'Data di nascita',
  isRequired: true,
  lastDate: DateTime.now(),
  validator: (d) => d != null && isAdult(d) ? null : tr('must_be_adult'),
  onSaved: (d) => data.birth = d,
)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `initialValue` | `T?` | — | Valore iniziale (e valore ripristinato da `reset`). |
| `label` | `String?` | — | Testo dell'etichetta. |
| `hint` | `String?` | — | Testo segnaposto quando il campo è vuoto. Default da `NcStrings` dove previsto. |
| `helperText` | `String?` | — | Testo d'aiuto sotto il controllo. |
| `firstDate` | `DateTime?` | — | Prima data selezionabile. |
| `lastDate` | `DateTime?` | — | Ultima data selezionabile. |
| `isRequired` | `bool` | `false` | Se `true` il campo vuoto è un errore; il messaggio è `NcStrings.requiredField`. |
| `validator` | `FormFieldValidator<DateTime>?` | — | Restituisce un messaggio d'errore o `null` se il valore è valido. |
| `onSaved` | `FormFieldSetter<T>?` | — | Chiamato da `FormState.save()` con il valore corrente. |
| `autovalidateMode` | `AutovalidateMode?` | — | Quando validare automaticamente (vedi `AutovalidateMode`). |
| `onChanged` | `ValueChanged<DateTime>?` | — | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
