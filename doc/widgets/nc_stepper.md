# NcStepper

> Moduli · `lib/src/widgets/nc_inputs.dart` · [indice](../README.md) · [English](../en/widgets/nc_stepper.md)

Quantità con − e +: tre blocchi squadrati affiancati.

### Quando usarlo
Per piccole quantità intere (1–99).

### Esempio
```dart
NcStepper(label: 'Caricatori', value: qty, min: 0, max: 10, onChanged: (v) => setState(() => qty = v))
```

### Testi
`NcStrings.increase`, `decrease` (tooltip dei bottoni).

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`value`** | `int` | _obbligatorio_ | Valore corrente. |
| **`onChanged`** | `ValueChanged<int>?` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `min` | `int` | `0` | Valore minimo. |
| `max` | `int` | `99` | Valore massimo. |
| `step` | `int` | `1` | Incremento di ogni pressione. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `format` | `String Function(int value)?` | — | Converte il valore in testo. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
