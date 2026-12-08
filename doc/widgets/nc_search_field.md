# NcSearchField

> Moduli · `lib/src/widgets/nc_select.dart` · [indice](../README.md) · [English](../en/widgets/nc_search_field.md)

Campo di ricerca: icona lente, pulsante per svuotare e, se passati,
suggerimenti filtrati in una tendina sotto il campo.

### Quando usarlo
Per cercare in un elenco. Con `suggestions` propone le voci che contengono il testo digitato.

### Esempio
```dart
NcSearchField(
  hint: 'Cerca un contatto…',
  suggestions: contacts,
  onChanged: (q) => setState(() => query = q),
  onSuggestionSelected: openContact,
)
```

### Testi
`NcStrings.searchHint` (segnaposto di default), `NcStrings.clear` (tooltip della X).

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `controller` | `TextEditingController?` | — | Controller del testo, se vuoi leggerlo o modificarlo da fuori. |
| `hint` | `String?` | — | Testo segnaposto quando il campo è vuoto. Default da `NcStrings` dove previsto. |
| `onChanged` | `ValueChanged<String>?` | — | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `onSubmitted` | `ValueChanged<String>?` | — | Chiamato quando l'utente conferma con Invio. |
| `suggestions` | `List<String>` | `const []` | Elenco completo: il campo mostra quelli che contengono il testo digitato. |
| `onSuggestionSelected` | `ValueChanged<String>?` | — | Chiamato quando si sceglie un suggerimento. |
| `maxSuggestions` | `int` | `6` | Numero massimo di suggerimenti mostrati. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
