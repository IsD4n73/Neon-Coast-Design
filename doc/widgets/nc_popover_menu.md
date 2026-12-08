# NcPopoverMenu

> Navigazione · `lib/src/widgets/nc_select.dart` · [indice](../README.md) · [English](../en/widgets/nc_popover_menu.md)

Menu contestuale che si apre sotto `anchor` al tocco. Pannello con
barra rosa in alto; si chiude scegliendo una voce, toccando fuori o con Esc.

### Quando usarlo
Per azioni secondarie su un elemento (menu "⋮").

### Esempio
```dart
NcPopoverMenu(
  anchor: NcIconButton(icon: Icons.more_vert_rounded, tooltip: 'Altro', onPressed: () {}),
  items: [
    NcMenuItem(label: 'Condividi', icon: Icons.share_outlined, onTap: share),
    NcMenuItem(label: 'Blocca', icon: Icons.block_rounded, destructive: true, onTap: block),
  ],
)
```

### Comportamento
- Si apre sotto l'ancora (allineato a destra di default), con la barra rosa in alto; si chiude scegliendo, toccando fuori o con Esc.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`items`** | `List<NcMenuItem>` | _obbligatorio_ | Voci da mostrare. |
| **`anchor`** | `Widget` | _obbligatorio_ | Il widget che apre il menu (es. un NcIconButton con onPressed vuoto). |
| `width` | `double` | `220` | Larghezza del menu. |
| `alignRight` | `bool` | `true` | Allinea il bordo destro del menu a quello dell'ancora. |


## Tipi e funzioni collegati

### `NcMenuItem`

Voce di `NcPopoverMenu`.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`label`** | `String` | _obbligatorio_ | Testo dell'etichetta. |
| **`onTap`** | `VoidCallback` | _obbligatorio_ | Chiamato al tocco. |
| `icon` | `IconData?` | — | Icona. |
| `destructive` | `bool` | `false` | Mostra la voce in rosso (es. "Elimina"). |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
