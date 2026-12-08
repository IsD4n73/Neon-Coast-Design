# NcRatingInput

> Moduli · `lib/src/widgets/nc_rich_inputs.dart` · [indice](../README.md) · [English](../en/widgets/nc_rating_input.md)

Valutazione a stelle interattiva: anteprima al passaggio del mouse,
frecce della tastiera, tocco sulla stella già scelta per azzerare.
Con `onChanged` null è in sola lettura.

### Quando usarlo
Per chiedere una valutazione, o per mostrarla in sola lettura (`onChanged: null`).

### Esempio
```dart
NcRatingInput(value: rating, onChanged: (v) => setState(() => rating = v))
const NcRatingInput(value: 3, onChanged: null, size: 18)
```

### Comportamento
- Anteprima al passaggio del mouse; toccare la stella già scelta azzera (disattivabile con `allowClear: false`); frecce della tastiera.

### Testi
`NcStrings.rating(value, max)` per gli screen reader.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`value`** | `int` | _obbligatorio_ | Valore corrente. |
| **`onChanged`** | `ValueChanged<int>?` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `max` | `int` | `5` | Valore massimo. |
| `size` | `double` | `28` | Dimensione in pixel logici. |
| `color` | `Color?` | — | Colore principale; default dal tema. |
| `allowClear` | `bool` | `true` | Toccare la stella già scelta azzera la valutazione. |
| `label` | `String?` | — | Testo dell'etichetta. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
