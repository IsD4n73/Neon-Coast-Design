# NcSkeleton

> Overlay e feedback · `lib/src/widgets/nc_states.dart` · [indice](../README.md) · [English](../en/widgets/nc_skeleton.md)

Segnaposto di caricamento con un riflesso che scorre.
`width` null = tutta la larghezza disponibile.

### Quando usarlo
Al posto dei contenuti mentre caricano, con la stessa forma: l'utente capisce cosa sta arrivando.

### Esempio
```dart
if (loading)
  for (var i = 0; i < 3; i++) const NcSkeletonTile()
else
  ...items.map(MyTile.new),

const NcSkeleton(width: 120, height: 14)
const NcSkeleton.line()
const NcSkeleton.square(size: 44)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `width` | `double?` | — | Larghezza. |
| `height` | `double` | `14` | Altezza. |

## Costruttore `NcSkeleton.line`

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `width` | `double?` | — | Larghezza. |

## Costruttore `NcSkeleton.square`

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `size` | `double` | `44` | Dimensione in pixel logici. |


## Tipi e funzioni collegati

### `NcSkeletonTile`

Scheletro pronto per una riga di lista: quadrato + due righe di testo.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `avatarSize` | `double` | `40` | Lato del quadrato a sinistra. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
