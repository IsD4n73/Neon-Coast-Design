# NcNotification

> Overlay e feedback · `lib/src/widgets/nc_notification.dart` · [indice](../README.md) · [English](../en/widgets/nc_notification.md)

Notifica in stile "smartphone in-game": icona app, mittente, messaggio.

### Quando usarlo
Per notifiche in stile smartphone: fisse in una lista (`NcNotification`) o temporanee che scendono dall'alto (`NcToast.show`).

### Esempio
```dart
NcToast.show(
  context,
  title: 'Nuova missione',
  message: 'Raggiungi il molo prima del tramonto.',
  icon: Icons.flag_outlined,
);
```

### Testi
`NcStrings.notificationApp`, `notificationNow` (default di `app` e `time`).

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`title`** | `String` | _obbligatorio_ | Titolo. |
| **`message`** | `String` | _obbligatorio_ | Testo del messaggio. |
| `app` | `String?` | — | Nome dell'app mittente. Default `NcStrings.notificationApp`. |
| `icon` | `IconData` | `Icons.chat_bubble_rounded` | Icona. |
| `color` | `Color?` | — | Colore principale; default dal tema. |
| `time` | `String?` | — | Ora mostrata in alto a destra. Default `NcStrings.notificationNow`. |
| `onTap` | `VoidCallback?` | — | Chiamato al tocco. |
| `accentTop` | `bool` | `true` | Barra colorata in alto, come in NcCard. |
| `accentColor` | `Color?` | — | Colore della barra; di default il primario del tema. |


## Tipi e funzioni collegati

### `NcToast`

Mostra una `NcNotification` che scivola dall'alto e si chiude da sola.

#### `NcToast.show(…)`

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`context`** _(posizionale)_ | `BuildContext` | _obbligatorio_ | `BuildContext` da cui aprire l'overlay. |
| **`title`** | `String` | _obbligatorio_ | Titolo. |
| **`message`** | `String` | _obbligatorio_ | Testo del messaggio. |
| `app` | `String?` | — | Nome dell'app mittente. Default `NcStrings.notificationApp`. |
| `icon` | `IconData` | `Icons.chat_bubble_rounded` | Icona. |
| `color` | `Color?` | — | Colore principale; default dal tema. |
| `accentColor` | `Color?` | — | Colore della barra in alto; default il primario del tema. |
| `duration` | `Duration` | `const Duration(seconds: 3)` | Durata. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
