# NcTimeline

> Dati · `lib/src/widgets/nc_content.dart` · [indice](../README.md) · [English](../en/widgets/nc_timeline.md)

Sequenza verticale di passi collegati da una linea. Il segno di ogni
passo è un rombo: pieno se fatto, bordato e pulsante se in corso.

### Quando usarlo
Per sequenze di passi con stato (missioni, ordini, onboarding).

### Esempio
```dart
const NcTimeline(steps: [
  NcTimelineStep(title: 'Incontra Ricky', time: '21:40', status: NcStepStatus.done),
  NcTimelineStep(title: 'Raggiungi il molo', status: NcStepStatus.active),
  NcTimelineStep(title: 'Fuga'),
])
```

### Valori
`NcStepStatus`: `done`, `active` (il rombo pulsa), `pending`, `failed`.

### Testi
`NcStrings.stepDone`, `stepActive`, `stepPending`, `stepFailed`.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`steps`** | `List<NcTimelineStep>` | _obbligatorio_ | Passi da mostrare. |


## Tipi e funzioni collegati

### `NcTimelineStep`

Passo di `NcTimeline`.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`title`** | `String` | _obbligatorio_ | Titolo. |
| `description` | `String?` | — | Testo secondario sotto l'etichetta. |
| `time` | `String?` | — | Ora mostrata in alto a destra. Default `NcStrings.notificationNow`. |
| `status` | `NcStepStatus` | `NcStepStatus.pending` | Stato del passo: done, active, pending, failed. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
