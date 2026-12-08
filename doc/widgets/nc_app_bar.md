# NcAppBar

> Navigazione · `lib/src/widgets/nc_app_bar.dart` · [indice](../README.md) · [English](../en/widgets/nc_app_bar.md)

Barra superiore: freccia indietro automatica, titolo (o marchio), azioni.

### Quando usarlo
Come barra superiore delle pagine interne. In cima alle pagine principali puoi usare un `NcBrandMark` come `titleWidget`.

### Esempio
```dart
Scaffold(
  appBar: NcAppBar(
    title: 'Garage',
    actions: [NcIconButton(icon: Icons.search_rounded, tooltip: 'Cerca', onPressed: openSearch)],
  ),
)
```

### Comportamento
- Se la pagina può tornare indietro mostra da sola la freccia (tooltip `NcStrings.back`).

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `title` | `String?` | — | Titolo. |
| `titleWidget` | `Widget?` | — | Alternativa a `title`, ad esempio un NcBrandMark. |
| `leading` | `Widget?` | — | Widget a sinistra. |
| `actions` | `List<Widget>` | `const []` | Bottoni o azioni. |
| `automaticallyImplyLeading` | `bool` | `true` | Mostra da sola la freccia indietro se la pagina può tornare indietro. |
| `height` | `double` | `60` | Altezza. |
| `transparent` | `bool` | `false` | Senza fondo né bordo: per stare sopra un'illustrazione. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
