# NcCheckboxFormField

> Form · `lib/src/widgets/nc_form_fields.dart` · [indice](../README.md) · [English](../en/widgets/nc_checkbox_form_field.md)

`NcCheckbox` dentro un `Form`. Con `isRequired` dev'essere spuntata
(es. accettazione dei termini).

### Quando usarlo
Per caselle che vanno validate, tipicamente l'accettazione dei termini (`isRequired: true` = deve essere spuntata).

### Esempio
```dart
NcCheckboxFormField(label: 'Accetto i termini di servizio', isRequired: true)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `initialValue` | `bool` | `false` | Valore iniziale (e valore ripristinato da `reset`). |
| **`label`** | `String` | _obbligatorio_ | Testo dell'etichetta. |
| `description` | `String?` | — | Testo secondario sotto l'etichetta. |
| `isRequired` | `bool` | `false` | Se `true` il campo vuoto è un errore; il messaggio è `NcStrings.requiredField`. |
| `validator` | `FormFieldValidator<bool>?` | — | Restituisce un messaggio d'errore o `null` se il valore è valido. |
| `onSaved` | `FormFieldSetter<T>?` | — | Chiamato da `FormState.save()` con il valore corrente. |
| `autovalidateMode` | `AutovalidateMode?` | — | Quando validare automaticamente (vedi `AutovalidateMode`). |
| `onChanged` | `ValueChanged<bool>?` | — | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
