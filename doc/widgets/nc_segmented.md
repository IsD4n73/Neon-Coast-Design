# NcSegmented

> Moduli · `lib/src/widgets/nc_inputs.dart` · [indice](../README.md) · [English](../en/widgets/nc_segmented.md)

Scelta tra 2–4 opzioni: blocco pieno primario che scorre sotto
l'opzione attiva.

### Quando usarlo
Per scegliere tra 2–4 opzioni sempre visibili (periodo, vista).

### Esempio
```dart
NcSegmented<String>(
  value: period,
  onChanged: (v) => setState(() => period = v),
  segments: const [('day', 'Giorno'), ('week', 'Settimana'), ('month', 'Mese')],
)
```

### Note
- Senza `expand` ogni segmento è largo `segmentWidth`; con `expand` si dividono la larghezza.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`segments`** | `List<(T, String)>` | _obbligatorio_ | Coppie valore → etichetta, nell'ordine di visualizzazione. |
| **`value`** | `T` | _obbligatorio_ | Valore corrente. |
| **`onChanged`** | `ValueChanged<T>?` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `expand` | `bool` | `false` | Occupa tutta la larghezza disponibile. |
| `segmentWidth` | `double` | `96` | Larghezza di ciascun segmento quando `expand` è false. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
