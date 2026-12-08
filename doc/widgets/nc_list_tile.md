# NcListTile

> Contenitori e contenuti · `lib/src/widgets/nc_controls.dart` · [indice](../README.md) · [English](../en/widgets/nc_list_tile.md)

Riga impostazioni: icona, titolo, sottotitolo, controllo a destra.

### Quando usarlo
Per righe di elenchi e impostazioni: icona in un quadrato colorato, titolo, sottotitolo e un controllo a destra.

### Esempio
```dart
NcListTile(
  icon: Icons.notifications_none_rounded,
  title: 'Notifiche',
  subtitle: 'Messaggi e chiamate',
  trailing: NcSwitch(value: on, onChanged: (v) => setState(() => on = v)),
)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`title`** | `String` | _obbligatorio_ | Titolo. |
| `subtitle` | `String?` | — | Sottotitolo. |
| `icon` | `IconData?` | — | Icona. |
| `trailing` | `Widget?` | — | Widget a destra. |
| `onTap` | `VoidCallback?` | — | Chiamato al tocco. |
| `iconColor` | `Color?` | — | Colore dell'icona e del suo riquadro; default il primario. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
