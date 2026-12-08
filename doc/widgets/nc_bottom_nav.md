# NcBottomNav

> Navigazione · `lib/src/widgets/nc_controls.dart` · [indice](../README.md) · [English](../en/widgets/nc_bottom_nav.md)

Barra di navigazione inferiore: pannello scuro, voce attiva con barra
primaria in alto e testo condensato.

### Quando usarlo
Navigazione principale su telefono, 3–5 voci. Su tablet e desktop usa `NcSideNav`.

### Esempio
```dart
Scaffold(
  bottomNavigationBar: NcBottomNav(
    currentIndex: tab,
    onTap: (i) => setState(() => tab = i),
    items: const [
      NcNavItem(icon: Icons.map_outlined, label: 'Mappa'),
      NcNavItem(icon: Icons.person_outline, label: 'Profilo'),
    ],
  ),
)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`items`** | `List<NcNavItem>` | _obbligatorio_ | Voci da mostrare. |
| **`currentIndex`** | `int` | _obbligatorio_ | Indice della voce attiva. |
| **`onTap`** | `ValueChanged<int>` | _obbligatorio_ | Chiamato al tocco. |


## Tipi e funzioni collegati

### `NcNavItem`

Voce di `NcBottomNav`: icona ed etichetta.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`icon`** | `IconData` | _obbligatorio_ | Icona. |
| **`label`** | `String` | _obbligatorio_ | Testo dell'etichetta. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
