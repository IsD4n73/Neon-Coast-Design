# NcLink

> Testo e marchio · `lib/src/widgets/nc_brand.dart` · [indice](../README.md) · [English](../en/widgets/nc_link.md)

Link testuale isolato (es. "Torna alle app").

### Quando usarlo
Per un'azione secondaria testuale isolata ("Torna alle app", "Reinvia codice").

### Esempio
```dart
NcLink('Torna alle app', onTap: () => Navigator.pop(context))
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`text`** _(posizionale)_ | `String` | _obbligatorio_ | Testo. |
| **`onTap`** | `VoidCallback` | _obbligatorio_ | Chiamato al tocco. |
| `underline` | `bool` | `false` | Sottolinea sempre (non solo al passaggio del mouse). |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
