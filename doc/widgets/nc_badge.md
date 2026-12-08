# NcBadge

> Bottoni e azioni · `lib/src/widgets/nc_badge.dart` · [indice](../README.md) · [English](../en/widgets/nc_badge.md)

Etichetta compatta (es. "NEW", "HOT", "+$500").

### Quando usarlo
Per etichette brevi e non interattive: stato, novità, prezzo.

### Esempio
```dart
const NcBadge(label: 'Nuovo', solid: true)
const NcBadge(label: 'Vendita', color: NcColors.oceanTeal, icon: Icons.sell_outlined)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`label`** | `String` | _obbligatorio_ | Testo dell'etichetta. |
| `color` | `Color?` | — | Colore principale; default dal tema. |
| `icon` | `IconData?` | — | Icona. |
| `solid` | `bool` | `false` | Riempimento pieno invece che trasparente. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
