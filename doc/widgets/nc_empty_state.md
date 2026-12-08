# NcEmptyState

> Overlay e feedback · `lib/src/widgets/nc_states.dart` · [indice](../README.md) · [English](../en/widgets/nc_empty_state.md)

Stato vuoto: segno grafico, titolo condensato, spiegazione e azione.

### Quando usarlo
Per liste e pagine vuote: spiega perché è vuoto e cosa fare.

### Esempio
```dart
NcEmptyState(
  title: 'Garage vuoto',
  message: 'Completa una missione per ottenere un veicolo.',
  actionLabel: 'Trova veicoli',
  onAction: openShop,
)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`title`** | `String` | _obbligatorio_ | Titolo. |
| `message` | `String?` | — | Testo del messaggio. |
| `icon` | `IconData?` | — | Senza icona mostra il rombo dorato del marchio. |
| `actionLabel` | `String?` | — | Testo del bottone d'azione. |
| `onAction` | `VoidCallback?` | — | Chiamato premendo il bottone d'azione. |
| `compact` | `bool` | `false` | Versione più compatta. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
