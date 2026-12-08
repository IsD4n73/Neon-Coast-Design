# NcRadio

> Moduli · `lib/src/widgets/nc_selection.dart` · [indice](../README.md) · [English](../en/widgets/nc_radio.md)

Scelta esclusiva. Il segno è un rombo, coerente con il marchio.

### Quando usarlo
Per una scelta esclusiva tra poche opzioni, tutte visibili. Il segno è un rombo, coerente con il marchio.

### Esempio
```dart
for (final d in ['facile', 'normale', 'difficile'])
  NcRadio<String>(
    value: d,
    groupValue: difficulty,
    label: d,
    onChanged: (v) => setState(() => difficulty = v),
  )
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`value`** | `T` | _obbligatorio_ | Valore corrente. |
| **`groupValue`** | `T?` | _obbligatorio_ | Valore attualmente scelto nel gruppo: questo radio è attivo se coincide con value. |
| **`onChanged`** | `ValueChanged<T>?` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `description` | `String?` | — | Testo secondario sotto l'etichetta. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
