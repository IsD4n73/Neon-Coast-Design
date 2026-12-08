# NcCheckbox

> Moduli · `lib/src/widgets/nc_selection.dart` · [indice](../README.md) · [English](../en/widgets/nc_checkbox.md)

Casella di spunta squadrata.

### Quando usarlo
Per opzioni indipendenti attivabili. Dentro un `Form` usa `NcCheckboxFormField`.

### Esempio
```dart
NcCheckbox(
  value: newsletter,
  label: 'Newsletter',
  description: 'Una mail a settimana.',
  onChanged: (v) => setState(() => newsletter = v),
)
```

### Comportamento
- Si tocca tutta la riga (casella + etichetta). `onChanged: null` la disattiva.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`value`** | `bool` | _obbligatorio_ | Valore corrente. |
| **`onChanged`** | `ValueChanged<bool>?` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `description` | `String?` | — | Testo secondario sotto l'etichetta. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
