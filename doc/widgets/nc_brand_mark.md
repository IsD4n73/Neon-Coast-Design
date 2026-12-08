# NcBrandMark

> Testo e marchio · `lib/src/widgets/nc_brand.dart` · [indice](../README.md) · [English](../en/widgets/nc_brand_mark.md)

Marchio/kicker: rombo dorato + etichetta maiuscola nel colore primario.

### Quando usarlo
Per il marchio dell'app o come kicker sopra un titolo: rombo dorato + etichetta maiuscola nel colore primario.

### Esempio
```dart
const NcBrandMark(label: 'Coast Missions')
const NcBrandMark(label: 'Novità', size: 12, color: NcColors.oceanTeal)
const NcDiamond(size: 10) // solo il rombo
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`label`** | `String` | _obbligatorio_ | Testo dell'etichetta. |
| `size` | `double` | `14` | Dimensione in pixel logici. |
| `color` | `Color?` | — | Colore principale; default dal tema. |
| `diamondColor` | `Color?` | — | Colore del rombo; default l'accento del tema (oro). |


## Tipi e funzioni collegati

### `NcDiamond`

Rombo pieno, l'elemento grafico distintivo del sistema.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `size` | `double` | `10` | Dimensione in pixel logici. |
| `color` | `Color?` | — | Colore principale; default dal tema. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
