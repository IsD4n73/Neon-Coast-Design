# NcStatBar

> HUD · `lib/src/widgets/nc_hud.dart` · [indice](../README.md) · [English](../en/widgets/nc_stat_bar.md)

Barra a segmenti stile HUD (salute, armatura, stamina, progresso...).

### Quando usarlo
Per valori 0..1 in stile HUD: salute, armatura, stamina, progresso di un livello.

### Esempio
```dart
NcStatBar(label: 'Salute', value: health, color: NcColors.palmGreen)
const NcStatBar(label: 'Stamina', value: 0.7, segments: 20, height: 5)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`value`** | `double` | _obbligatorio_ | Valore tra 0 e 1. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `color` | `Color?` | — | Colore principale; default dal tema. |
| `segments` | `int` | `10` | Numero di segmenti. |
| `height` | `double` | `8` | Altezza. |
| `showValue` | `bool` | `true` | Mostra il valore in percentuale. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
