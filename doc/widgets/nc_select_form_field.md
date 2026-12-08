# NcSelectFormField

> Form · `lib/src/widgets/nc_form_fields.dart` · [indice](../README.md) · [English](../en/widgets/nc_select_form_field.md)

`NcSelect` dentro un `Form`.

### Esempio
```dart
NcSelectFormField<String>(
  label: 'Piattaforma',
  isRequired: true,
  items: const [NcSelectItem(value: 'pc', label: 'PC')],
  onSaved: (v) => data.platform = v,
)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`items`** | `List<NcSelectItem<T>>` | _obbligatorio_ | Voci da mostrare. |
| `initialValue` | `T?` | — | Valore iniziale (e valore ripristinato da `reset`). |
| `label` | `String?` | — | Testo dell'etichetta. |
| `hint` | `String?` | — | Testo segnaposto quando il campo è vuoto. Default da `NcStrings` dove previsto. |
| `helperText` | `String?` | — | Testo d'aiuto sotto il controllo. |
| `icon` | `IconData?` | — | Icona. |
| `isRequired` | `bool` | `false` | Se `true` il campo vuoto è un errore; il messaggio è `NcStrings.requiredField`. |
| `validator` | `FormFieldValidator<T>?` | — | Restituisce un messaggio d'errore o `null` se il valore è valido. |
| `onSaved` | `FormFieldSetter<T>?` | — | Chiamato da `FormState.save()` con il valore corrente. |
| `autovalidateMode` | `AutovalidateMode?` | — | Quando validare automaticamente (vedi `AutovalidateMode`). |
| `onChanged` | `ValueChanged<T>?` | — | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
