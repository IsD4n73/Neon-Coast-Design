# NcTextToggle

> Testo e marchio · `lib/src/widgets/nc_brand.dart` · [indice](../README.md) · [English](../en/widgets/nc_text_toggle.md)

Selettore testuale tra poche opzioni: "Telefono / Email".
L'opzione attiva è chiara e in grassetto, le altre attenuate.

### Quando usarlo
Per scegliere tra 2–3 modalità in modo discreto sopra un campo ("Telefono / Email"). Se la scelta è più importante usa `NcSegmented`.

### Esempio
```dart
NcTextToggle(
  options: const ['Telefono', 'Email'],
  selected: mode,
  onChanged: (i) => setState(() => mode = i),
)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`options`** | `List<String>` | _obbligatorio_ | Opzioni, nell'ordine di visualizzazione. |
| **`selected`** | `int` | _obbligatorio_ | Indice o valore selezionato. |
| **`onChanged`** | `ValueChanged<int>` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `separator` | `String` | `'/'` | Carattere tra le opzioni. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
