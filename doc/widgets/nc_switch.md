# NcSwitch

> Moduli · `lib/src/widgets/nc_controls.dart` · [indice](../README.md) · [English](../en/widgets/nc_switch.md)

Interruttore squadrato: traccia primaria quando attivo.

### Quando usarlo
Per impostazioni on/off che hanno effetto immediato.

### Esempio
```dart
NcSwitch(value: radio, onChanged: (v) => setState(() => radio = v))
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`value`** | `bool` | _obbligatorio_ | Valore corrente. |
| **`onChanged`** | `ValueChanged<bool>?` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
