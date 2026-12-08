# NcHeatLevel

> HUD · `lib/src/widgets/nc_hud.dart` · [indice](../README.md) · [English](../en/widgets/nc_heat_level.md)

Indicatore a stelle del "livello di allerta" (0..max). Le stelle attive pulsano.

### Quando usarlo
Per un livello a stelle in sola lettura (allerta, difficoltà). Per farlo scegliere all'utente usa `NcRatingInput`.

### Esempio
```dart
NcHeatLevel(level: 3)
```

### Testi
`NcStrings.heatLevel(level, max)` per gli screen reader.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`level`** | `int` | _obbligatorio_ | Livello attuale. |
| `max` | `int` | `5` | Valore massimo. |
| `size` | `double` | `22` | Dimensione in pixel logici. |
| `color` | `Color?` | — | Colore principale; default dal tema. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
