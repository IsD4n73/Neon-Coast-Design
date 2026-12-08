# NcSunsetBackground

> Contenitori e contenuti · `lib/src/widgets/nc_sunset_background.dart` · [indice](../README.md) · [English](../en/widgets/nc_sunset_background.md)

Sfondo illustrato: cielo al tramonto, sole a strisce retrò,
oceano con riflessi e silhouette di palme. Tutto disegnato in codice.

### Quando usarlo
Come sfondo di copertine, intestazioni o schermate di caricamento. È disegnato in codice: nessun asset.

### Esempio
```dart
SizedBox(
  height: 400,
  child: NcSunsetBackground(
    dim: 0.2,
    child: SafeArea(child: MyHeroContent()),
  ),
)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `child` | `Widget?` | — | Contenuto. |
| `horizon` | `double` | `0.62` | Posizione verticale dell'orizzonte (0..1). |
| `palms` | `bool` | `true` | Disegna le palme. |
| `dim` | `double` | `0.0` | Velo scuro sopra l'illustrazione per migliorare la leggibilità (0..1). |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
