# NcIconButton

> Bottoni e azioni · `lib/src/widgets/nc_app_bar.dart` · [indice](../README.md) · [English](../en/widgets/nc_icon_button.md)

Bottone quadrato con sola icona, per barre e toolbar.

### Quando usarlo
Per azioni con sola icona in barre e toolbar. Metti sempre un `tooltip`: è anche il nome letto dagli screen reader.

### Esempio
```dart
NcIconButton(icon: Icons.search_rounded, tooltip: 'Cerca', onPressed: openSearch)
NcIconButton(icon: Icons.notifications_none_rounded, tooltip: 'Notifiche', badge: true, onPressed: openInbox)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`icon`** | `IconData` | _obbligatorio_ | Icona. |
| **`onPressed`** | `VoidCallback?` | _obbligatorio_ | Chiamato alla pressione. `null` = disabilitato. |
| `tooltip` | `String?` | — | Testo mostrato al passaggio del mouse e letto dagli screen reader. |
| `size` | `double` | `40` | Dimensione in pixel logici. |
| `bordered` | `bool` | `false` | Bordo e fondo sempre visibili (non solo al passaggio del mouse). |
| `badge` | `bool` | `false` | Mostra un piccolo rombo dorato in alto a destra (es. notifiche nuove). |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
