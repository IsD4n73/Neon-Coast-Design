# NcAvatar

> Contenitori e contenuti · `lib/src/widgets/nc_controls.dart` · [indice](../README.md) · [English](../en/widgets/nc_avatar.md)

Avatar quadrato (default) o tondo, con bordo opzionale e indicatore "online".

### Quando usarlo
Per persone e contatti. Quadrato di default, coerente con lo stile; tondo con `shape: NcAvatarShape.circle`.

### Esempio
```dart
const NcAvatar(initials: 'RK', online: true)
NcAvatar(image: NetworkImage(url), size: 56, shape: NcAvatarShape.circle)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `image` | `ImageProvider?` | — | Immagine (asset, rete, memoria…). |
| `initials` | `String?` | — | Iniziali mostrate se non c'è un'immagine. |
| `size` | `double` | `48` | Dimensione in pixel logici. |
| `online` | `bool` | `false` | Mostra il pallino verde "online". |
| `ring` | `bool` | `true` | Bordo attorno all'avatar. |
| `shape` | `NcAvatarShape` | `NcAvatarShape.square` | Forma: quadrata o tonda. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
