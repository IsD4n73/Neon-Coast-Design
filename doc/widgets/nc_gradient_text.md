# NcGradientText

> Testo e marchio · `lib/src/widgets/nc_text.dart` · [indice](../README.md) · [English](../en/widgets/nc_gradient_text.md)

Testo riempito con un gradiente (di default il tramonto del tema).

### Quando usarlo
Per un titolo o una parola da far risaltare con il gradiente tramonto. Usalo con parsimonia: una volta per schermata.

### Esempio
```dart
NcGradientText('TRAMONTO', style: context.nc.typography.display)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`text`** _(posizionale)_ | `String` | _obbligatorio_ | Testo. |
| `style` | `TextStyle?` | — | Stile del testo; default dal tema. |
| `gradient` | `Gradient?` | — | Gradiente; default quello del tema. |
| `textAlign` | `TextAlign?` | — | Allineamento del testo. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
