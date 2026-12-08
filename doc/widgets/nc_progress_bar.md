# NcProgressBar

> Overlay e feedback · `lib/src/widgets/nc_feedback.dart` · [indice](../README.md) · [English](../en/widgets/nc_progress_bar.md)

Barra di avanzamento piatta. Con `value` null è indeterminata
(un blocco che scorre).

### Quando usarlo
Per avanzamenti misurabili (`value` 0..1) o attese di durata ignota (`value: null`).

### Esempio
```dart
NcProgressBar(label: 'Download', value: 0.42)
const NcProgressBar(label: 'Connessione al server') // indeterminata
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `value` | `double?` | — | Valore corrente. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `showPercent` | `bool` | `true` | Mostra la percentuale. |
| `color` | `Color?` | — | Colore principale; default dal tema. |
| `height` | `double` | `6` | Altezza. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
