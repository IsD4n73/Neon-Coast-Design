# NcButton

> Bottoni e azioni · `lib/src/widgets/nc_button.dart` · [indice](../README.md) · [English](../en/widgets/nc_button.md)

Bottone piatto e squadrato con testo condensato maiuscolo.
Al passaggio del mouse si schiarisce, alla pressione si scurisce.

### Quando usarlo
Per ogni azione. Una sola `primary` per schermata; `secondary` per le alternative (es. login social), `outline`/`ghost` per azioni minori, `danger` per azioni distruttive, `gradient` solo per momenti speciali.

### Esempio
```dart
NcButton(label: 'Accetta', icon: Icons.flag_outlined, onPressed: accept)
NcButton(label: 'Google', variant: NcButtonVariant.secondary, expand: true, leading: googleLogo, onPressed: signIn)
NcButton(label: 'Invio', loading: true, onPressed: send)
const NcButton(label: 'Disattivo', onPressed: null)
```

### Valori
- `NcButtonVariant`: `primary`, `secondary`, `outline`, `ghost`, `danger`, `gradient`.
- `NcButtonSize`: `small` (34 px), `medium` (46 px), `large` (54 px).

### Comportamento
- Hover: si schiarisce; pressione: si scurisce e si riduce leggermente.
- Con `onPressed: null` è semitrasparente con cursore "vietato"; con `loading` mostra lo spinner e non risponde.
- L'etichetta è sempre maiuscola e si tronca con "…" se lo spazio non basta.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`label`** | `String` | _obbligatorio_ | Testo dell'etichetta. |
| **`onPressed`** | `VoidCallback?` | _obbligatorio_ | Chiamato alla pressione. `null` = disabilitato. |
| `icon` | `IconData?` | — | Icona. |
| `leading` | `Widget?` | — | Widget libero prima del testo (es. un logo). Ha la precedenza su `icon`. |
| `variant` | `NcButtonVariant` | `NcButtonVariant.primary` | Variante visiva. |
| `size` | `NcButtonSize` | `NcButtonSize.medium` | Altezza e corpo del testo: small, medium o large. |
| `expand` | `bool` | `false` | Occupa tutta la larghezza disponibile. |
| `loading` | `bool` | `false` | Mostra lo spinner e disattiva il bottone. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
