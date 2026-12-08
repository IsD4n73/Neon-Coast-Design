# NcChip

> Bottoni e azioni · `lib/src/widgets/nc_badge.dart` · [indice](../README.md) · [English](../en/widgets/nc_chip.md)

Chip selezionabile per filtri e categorie.

### Quando usarlo
Per filtri e categorie selezionabili.

### Esempio
```dart
Wrap(spacing: 8, children: [
  for (final c in ['Tutti', 'Auto', 'Moto'])
    NcChip(label: c, selected: filter == c, onTap: () => setState(() => filter = c)),
])
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`label`** | `String` | _obbligatorio_ | Testo dell'etichetta. |
| **`selected`** | `bool` | _obbligatorio_ | Chip attiva: riempita con il colore primario. |
| **`onTap`** | `VoidCallback` | _obbligatorio_ | Chiamato al tocco. |
| `icon` | `IconData?` | — | Icona. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
