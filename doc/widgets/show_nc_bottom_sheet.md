# showNcBottomSheet

> Overlay e feedback · `lib/src/widgets/nc_overlays.dart` · [indice](../README.md) · [English](../en/widgets/show_nc_bottom_sheet.md)

Pannello che sale dal basso, con maniglia e titolo opzionale.

Apre un pannello che sale dal basso, con maniglia, barra rosa in alto e titolo opzionale.

### Quando usarlo
Per scelte e azioni legate al contesto su telefono (filtri, opzioni, selezione da elenco).

### Esempio
```dart
showNcBottomSheet<void>(
  context,
  title: 'Scegli la radio',
  builder: (ctx) => MyRadioList(),
);
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`context`** _(posizionale)_ | `BuildContext` | _obbligatorio_ | `BuildContext` da cui aprire l'overlay. |
| **`builder`** | `WidgetBuilder` | _obbligatorio_ | Costruisce il contenuto. |
| `title` | `String?` | — | Titolo. |
| `scrollable` | `bool` | `false` | Contenuto alto: il pannello può occupare quasi tutto lo schermo. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
