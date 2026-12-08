# NcCard

> Contenitori e contenuti · `lib/src/widgets/nc_card.dart` · [indice](../README.md) · [English](../en/widgets/nc_card.md)

Pannello piatto con bordo sottile. Opzioni:
- `accentTop`: barra colorata in alto (colore primario o `accentColor`);
- `gradientBorder`: bordo con il gradiente del tema;
- `blur` > 0: effetto vetro sfocato sopra contenuti illustrati.

### Quando usarlo
Come pannello base per raggruppare contenuti. `accentTop` per dare importanza (form, dialoghi, elementi in evidenza); `blur` solo sopra illustrazioni o immagini.

### Esempio
```dart
NcCard(
  accentTop: true,
  child: Column(children: [...]),
)
NcCard(onTap: openDetail, child: ...) // card cliccabile
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`child`** | `Widget` | _obbligatorio_ | Contenuto. |
| `padding` | `EdgeInsetsGeometry` | `const EdgeInsets.all(NcSpacing.lg)` | Spazio interno. |
| `accentTop` | `bool` | `false` | Barra colorata in alto. |
| `accentColor` | `Color?` | — | Colore della barra in alto; default il primario del tema. |
| `gradientBorder` | `bool` | `false` | Bordo con il gradiente del tema. |
| `glow` | `bool` | `false` | Alone colorato (visibile solo con `NcTheme.glowIntensity` > 0). |
| `blur` | `double` | `0` | Intensità della sfocatura dello sfondo (0 = nessuna). |
| `elevated` | `bool` | `true` | Ombra scura morbida sotto il pannello. |
| `onTap` | `VoidCallback?` | — | Chiamato al tocco. |
| `borderRadius` | `BorderRadius` | `NcRadii.smAll` | Raggio degli angoli. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
