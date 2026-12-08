# NcTabs

> Navigazione · `lib/src/widgets/nc_selection.dart` · [indice](../README.md) · [English](../en/widgets/nc_tabs.md)

Schede orizzontali: testo condensato maiuscolo, linea primaria sotto
la scheda attiva. Con molte schede scorre orizzontalmente.

### Quando usarlo
Per passare tra viste dello stesso contenuto (Auto / Moto / Barche).

### Esempio
```dart
NcTabs(
  tabs: const ['Auto', 'Moto', 'Barche'],
  selected: tab,
  expand: true,
  onChanged: (i) => setState(() => tab = i),
)
```

### Note
- Senza `expand` le schede hanno la loro larghezza e, se non stanno, scorrono orizzontalmente.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`tabs`** | `List<String>` | _obbligatorio_ | Etichette delle schede. |
| **`selected`** | `int` | _obbligatorio_ | Indice o valore selezionato. |
| **`onChanged`** | `ValueChanged<int>` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `expand` | `bool` | `false` | Se true le schede si dividono la larghezza disponibile. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
