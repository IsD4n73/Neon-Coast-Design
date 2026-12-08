# NcTagInput

> Moduli · `lib/src/widgets/nc_rich_inputs.dart` · [indice](../README.md) · [English](../en/widgets/nc_tag_input.md)

Campo per più etichette: Invio o virgola aggiungono, Backspace sul campo
vuoto toglie l'ultima. I suggerimenti compaiono sotto come chip.

### Quando usarlo
Per più valori liberi (tag, parole chiave, destinatari).

### Esempio
```dart
NcTagInput(
  label: 'Tag',
  tags: tags,
  maxTags: 6,
  suggestions: const ['Furtivo', 'Notturno'],
  onChanged: (t) => setState(() => tags = t),
)
```

### Comportamento
- Invio o virgola aggiungono; Backspace sul campo vuoto toglie l'ultimo; doppioni (anche con maiuscole diverse) ignorati.
- Raggiunto `maxTags` il campo di testo sparisce e compare il messaggio del limite.

### Testi
`NcStrings.addTagHint`, `remove(tag)`, `maxItems(max)`.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`tags`** | `List<String>` | _obbligatorio_ | Tag correnti. |
| **`onChanged`** | `ValueChanged<List<String>>` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `suggestions` | `List<String>` | `const []` | Suggerimenti proposti mentre si scrive. |
| `maxTags` | `int?` | — | Numero massimo di tag; raggiunto, il campo sparisce. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `hint` | `String?` | — | Testo segnaposto quando il campo è vuoto. Default da `NcStrings` dove previsto. |
| `helperText` | `String?` | — | Testo d'aiuto sotto il controllo. |
| `errorText` | `String?` | — | Messaggio d'errore: se presente il controllo diventa rosso. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
