# NcBreadcrumbs

> Navigazione · `lib/src/widgets/nc_navigation.dart` · [indice](../README.md) · [English](../en/widgets/nc_breadcrumbs.md)

Percorso: i passi precedenti sono link, l'ultimo è la pagina corrente.
Va a capo se non c'è spazio.

### Quando usarlo
Nelle pagine profonde su desktop, per mostrare dove ci si trova e tornare indietro di più livelli.

### Esempio
```dart
NcBreadcrumbs(items: [
  NcBreadcrumb('Home', icon: Icons.home_outlined, onTap: goHome),
  NcBreadcrumb('Garage', onTap: goGarage),
  const NcBreadcrumb('Coupé Sunset GT'),
])
```

### Testi
`NcStrings.breadcrumbs` (nome della regione per gli screen reader).

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`items`** | `List<NcBreadcrumb>` | _obbligatorio_ | Voci da mostrare. |


## Tipi e funzioni collegati

### `NcBreadcrumb`

Passo di `NcBreadcrumbs`.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`label`** _(posizionale)_ | `String` | _obbligatorio_ | Testo dell'etichetta. |
| `onTap` | `VoidCallback?` | — | Chiamato al tocco. |
| `icon` | `IconData?` | — | Icona. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
