# NcAlert

> Overlay e feedback · `lib/src/widgets/nc_feedback.dart` · [indice](../README.md) · [English](../en/widgets/nc_alert.md)

Avviso dentro la pagina: barra colorata a sinistra, icona, titolo,
messaggio, azione opzionale e pulsante di chiusura.

### Quando usarlo
Per messaggi dentro la pagina che devono restare visibili (aggiornamenti, errori di connessione, avvisi).

### Esempio
```dart
NcAlert(
  type: NcAlertType.danger,
  title: 'Connessione persa',
  message: 'Impossibile raggiungere il server.',
  actionLabel: 'Riprova',
  onAction: retry,
  onClose: () => setState(() => hidden = true),
)
```

### Valori
`NcAlertType`: `info` (turchese), `success` (verde), `warning` (oro), `danger` (rosso).

### Testi
`NcStrings.close` (tooltip della X).

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `type` | `NcAlertType` | `NcAlertType.info` | Tipo: info, success, warning, danger (colore e icona). |
| `title` | `String?` | — | Titolo. |
| **`message`** | `String` | _obbligatorio_ | Testo del messaggio. |
| `actionLabel` | `String?` | — | Testo del bottone d'azione. |
| `onAction` | `VoidCallback?` | — | Chiamato premendo il bottone d'azione. |
| `onClose` | `VoidCallback?` | — | Se presente mostra la X per chiudere. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
