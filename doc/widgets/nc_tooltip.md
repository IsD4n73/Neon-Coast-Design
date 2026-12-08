# NcTooltip

> Overlay e feedback · `lib/src/widgets/nc_select.dart` · [indice](../README.md) · [English](../en/widgets/nc_tooltip.md)

Suggerimento al passaggio del mouse (o pressione lunga), nello stile
del sistema: pannello scuro con bordo primario e testo chiaro.

### Quando usarlo
Per spiegare icone e controlli senza testo. `NcIconButton` ha già un `tooltip` suo.

### Esempio
```dart
NcTooltip(message: 'Chiama', child: Icon(Icons.call_outlined))
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`message`** | `String` | _obbligatorio_ | Testo del messaggio. |
| **`child`** | `Widget` | _obbligatorio_ | Contenuto. |
| `preferBelow` | `bool` | `false` | Preferisce comparire sotto l'elemento. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
