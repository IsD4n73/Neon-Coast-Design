# NcDialog

> Overlay e feedback · `lib/src/widgets/nc_overlays.dart` · [indice](../README.md) · [English](../en/widgets/nc_dialog.md)

Finestra di dialogo: pannello con barra d'accento, titolo condensato,
messaggio e azioni. Di solito si apre con `showNcDialog` o `showNcConfirm`.

### Quando usarlo
Per conferme e scelte che bloccano il flusso. Per messaggi che non richiedono risposta usa `NcToast` o `NcAlert`.

### Esempio
```dart
final ok = await showNcConfirm(
  context,
  title: 'Vendere la villa?',
  message: 'L\'azione non si può annullare.',
  confirmLabel: 'Vendi',
  destructive: true,
);

showNcDialog(context, builder: (ctx) => NcDialog(
  title: 'Dettagli',
  content: MyContent(),
  actions: [NcButton(label: 'Chiudi', expand: true, onPressed: () => Navigator.pop(ctx))],
));
```

### Testi
`NcStrings.confirm`, `cancel`, `close` (etichetta dello sfondo per gli screen reader).

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`title`** | `String` | _obbligatorio_ | Titolo. |
| `kicker` | `String?` | — | Etichetta piccola sopra il titolo. |
| `message` | `String?` | — | Testo del messaggio. |
| `content` | `Widget?` | — | Contenuto libero sotto il messaggio (es. un calendario, un form). |
| `actions` | `List<Widget>` | `const []` | Bottoni in fondo; impilati a tutta larghezza. |
| `accentColor` | `Color?` | — | Colore della barra in alto; default il primario del tema. |
| `maxWidth` | `double` | `420` | Larghezza massima del dialogo. |


## Tipi e funzioni collegati

### `showNcDialog`

Apre un `NcDialog` con dissolvenza e leggero zoom.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`context`** _(posizionale)_ | `BuildContext` | _obbligatorio_ | `BuildContext` da cui aprire l'overlay. |
| **`builder`** | `WidgetBuilder` | _obbligatorio_ | Costruisce il contenuto. |
| `dismissible` | `bool` | `true` | Si chiude toccando fuori. |


### `showNcConfirm`

Conferma sì/no. Restituisce `true` se l'utente conferma.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`context`** _(posizionale)_ | `BuildContext` | _obbligatorio_ | `BuildContext` da cui aprire l'overlay. |
| **`title`** | `String` | _obbligatorio_ | Titolo. |
| `message` | `String?` | — | Testo del messaggio. |
| `kicker` | `String?` | — | Etichetta piccola sopra il titolo. |
| `confirmLabel` | `String?` | — | Testo del bottone di conferma. Default `NcStrings.confirm`. |
| `cancelLabel` | `String?` | — | Testo del bottone di annullamento. Default `NcStrings.cancel`. |
| `destructive` | `bool` | `false` | Azione distruttiva: barra e bottone di conferma rossi. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
