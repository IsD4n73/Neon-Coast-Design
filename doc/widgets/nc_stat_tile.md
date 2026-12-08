# NcStatTile

> Dati · `lib/src/widgets/nc_data.dart` · [indice](../README.md) · [English](../en/widgets/nc_stat_tile.md)

Riquadro statistica: etichetta, numero grande condensato, variazione.

### Quando usarlo
Per numeri chiave in dashboard e profili.

### Esempio
```dart
const NcStatTile(label: 'Patrimonio', value: r'$2.6M', delta: 12, caption: 'questa settimana')
const NcStatTile(label: 'Allerta media', value: '1.8', delta: -20, invertDelta: true)
```

### Note
- `delta` positivo ▲ verde, negativo ▼ rosso; con `invertDelta` i colori si invertono (per metriche dove scendere è bene).
- Il valore si riduce per stare nello spazio invece di andare a capo.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`label`** | `String` | _obbligatorio_ | Testo dell'etichetta. |
| **`value`** | `String` | _obbligatorio_ | Già formattato (es. "$1,250,000", "47", "12h 30m"). |
| `delta` | `double?` | — | Variazione: positiva ▲ verde, negativa ▼ rossa. |
| `deltaSuffix` | `String` | `'%'` | Unità della variazione (es. "%", "" per valori assoluti). |
| `caption` | `String?` | — | Testo piccolo accanto alla variazione (es. "questa settimana"). |
| `icon` | `IconData?` | — | Icona. |
| `valueColor` | `Color?` | — | Colore del numero; default testo chiaro. |
| `invertDelta` | `bool` | `false` | Per metriche dove scendere è positivo (es. livello di allerta). |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
