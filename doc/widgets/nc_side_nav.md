# NcSideNav

> Navigazione · `lib/src/widgets/nc_navigation.dart` · [indice](../README.md) · [English](../en/widgets/nc_side_nav.md)

Navigazione laterale per tablet e desktop. Espansa mostra icone ed
etichette; ridotta solo le icone, con l'etichetta nel tooltip.
La voce attiva ha la barra primaria a sinistra.

### Quando usarlo
Navigazione principale su tablet e desktop. Riducila a sole icone quando lo spazio è poco.

### Esempio
```dart
Row(children: [
  NcSideNav(
    expanded: expanded,
    onToggleExpanded: () => setState(() => expanded = !expanded),
    selectedIndex: index,
    onSelected: (i) => setState(() => index = i),
    header: const NcBrandMark(label: 'Coast'),
    items: const [
      NcSideNavItem(icon: Icons.map_outlined, label: 'Mappa', section: 'Gioco'),
      NcSideNavItem(icon: Icons.flag_outlined, label: 'Missioni', badge: '3'),
    ],
  ),
  Expanded(child: content),
])
```

### Comportamento
- Ridotta: le etichette compaiono nei tooltip, le sezioni diventano linee, i badge un rombo dorato.

### Testi
`NcStrings.expandMenu`, `collapseMenu`.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`items`** | `List<NcSideNavItem>` | _obbligatorio_ | Voci da mostrare. |
| **`selectedIndex`** | `int` | _obbligatorio_ | Indice della voce attiva. |
| **`onSelected`** | `ValueChanged<int>` | _obbligatorio_ | Chiamato con l'indice della voce scelta. |
| `expanded` | `bool` | `true` | Espansa (icone ed etichette) o ridotta (solo icone). |
| `onToggleExpanded` | `VoidCallback?` | — | Se presente mostra il pulsante per espandere/ridurre. |
| `header` | `Widget?` | — | In alto (es. NcBrandMark). Da ridotta viene nascosto. |
| `footer` | `Widget?` | — | In fondo (es. avatar dell'utente). |
| `expandedWidth` | `double` | `248` | Larghezza da espansa. |
| `collapsedWidth` | `double` | `72` | Larghezza da ridotta. |


## Tipi e funzioni collegati

### `NcSideNavItem`

Voce di `NcSideNav`.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`icon`** | `IconData` | _obbligatorio_ | Icona. |
| **`label`** | `String` | _obbligatorio_ | Testo dell'etichetta. |
| `badge` | `String?` | — | Testo breve a destra (es. "3", "NEW"). |
| `section` | `String?` | — | Se presente, mostra un'intestazione di gruppo prima di questa voce. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
