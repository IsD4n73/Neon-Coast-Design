# NcSlider

> Moduli · `lib/src/widgets/nc_inputs.dart` · [indice](../README.md) · [English](../en/widgets/nc_slider.md)

Cursore squadrato: traccia piatta, riempimento primario, maniglia a rombo.
Si trascina, si tocca e si regola con le frecce della tastiera.

### Quando usarlo
Per valori in un intervallo dove conta più la posizione che il numero esatto (volume, sensibilità).

### Esempio
```dart
NcSlider(
  label: 'Volume',
  value: volume,
  divisions: 10,
  onChanged: (v) => setState(() => volume = v),
)
NcSlider(
  label: 'Sensibilità',
  value: sens, min: 1, max: 10,
  valueLabel: (v) => v.toStringAsFixed(1),
  onChanged: (v) => setState(() => sens = v),
)
```

### Comportamento
- Si trascina, si tocca sulla traccia e si regola con le frecce (dopo il tocco ha il focus).
- Per gli screen reader è uno slider con "aumenta/diminuisci".

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`value`** | `double` | _obbligatorio_ | Valore corrente. |
| **`onChanged`** | `ValueChanged<double>?` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `min` | `double` | `0` | Valore minimo. |
| `max` | `double` | `1` | Valore massimo. |
| `divisions` | `int?` | — | Numero di scatti; null = continuo. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `valueLabel` | `String Function(double value)?` | — | Testo del valore mostrato a destra dell'etichetta; null = percentuale. |
| `onChangeEnd` | `ValueChanged<double>?` | — | Chiamato a fine trascinamento o tocco, con il valore finale. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
