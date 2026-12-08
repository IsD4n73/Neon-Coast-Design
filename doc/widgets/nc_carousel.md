# NcCarousel

> Dati · `lib/src/widgets/nc_rich_inputs.dart` · [indice](../README.md) · [English](../en/widgets/nc_carousel.md)

Scorre tra più pannelli: frecce ai lati, indicatore a rombi sotto,
riproduzione automatica opzionale (in pausa con il mouse sopra).

### Quando usarlo
Per contenuti in evidenza o elenchi orizzontali sfogliabili.

### Esempio
```dart
NcCarousel(
  height: 240,
  autoPlay: const Duration(seconds: 4),
  children: [for (final v in vehicles) NcMediaCard(title: v.name, image: v.photo)],
)
NcCarousel(height: 120, viewportFraction: 0.4, loop: false, showArrows: false, children: [...])
```

### Comportamento
- La riproduzione automatica si ferma con il mouse sopra. I rombi sotto sono cliccabili.

### Testi
`NcStrings.previousSlide`, `nextSlide`, `goToSlide`.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`children`** | `List<Widget>` | _obbligatorio_ | Pannelli da scorrere. |
| `height` | `double` | `220` | Altezza. |
| `viewportFraction` | `double` | `1` | < 1 mostra un pezzo dei pannelli vicini (es. 0.85). |
| `autoPlay` | `Duration?` | — | Intervallo della riproduzione automatica; null = spenta. |
| `loop` | `bool` | `true` | Dopo l'ultimo pannello torna al primo (e viceversa). |
| `showArrows` | `bool` | `true` | Mostra le frecce ai lati. |
| `onPageChanged` | `ValueChanged<int>?` | — | Chiamato con l'indice del pannello visibile. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
