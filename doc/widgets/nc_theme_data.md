# NcThemeData

> Sistema · `lib/src/theme/nc_theme.dart` · [indice](../README.md) · [English](../en/widgets/nc_theme_data.md)

Costruisce un `ThemeData` Material 3 completo in stile Neon Coast.

### Quando usarlo
Sempre: è il punto di partenza. Crea il `ThemeData` Material 3 con colori, tipografia e l'estensione `NcTheme`, da cui tutti i widget leggono i token.

### Esempio
```dart
MaterialApp(
  theme: NcThemeData.dark(
    displayFont: (s) => GoogleFonts.barlowCondensed(textStyle: s),
    bodyFont: (s) => GoogleFonts.figtree(textStyle: s),
    strings: NcStrings.italian,
  ),
  home: const HomePage(),
);
```

### Note
- Senza font esterni la libreria usa il font di sistema: per l'aspetto condensato passa `displayFont`/`displayFamily`.
- Dentro i widget leggi i token con `context.nc` (es. `context.nc.primary`, `context.nc.typography.title`).
- `override` sostituisce l'intera `NcTheme`: utile per cambiare colori (`NcTheme(typography: …, primary: …)`) o riaccendere il glow (`glowIntensity: 1`).

## `NcThemeData.dark(…)`

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `displayFamily` | `String?` | — | Famiglia del font per titoli e bottoni, registrata nel pubspec dell'app. |
| `bodyFamily` | `String?` | — | Famiglia del font per il testo, registrata nel pubspec dell'app. |
| `displayFont` | `NcFontApplier?` | — | Applica un font ai titoli, es. `(s) => GoogleFonts.barlowCondensed(textStyle: s)`. Ha la precedenza su `displayFamily`. |
| `bodyFont` | `NcFontApplier?` | — | Applica un font al testo. Ha la precedenza su `bodyFamily`. |
| `strings` | `NcStrings` | `NcStrings.italian` | Testi dei widget per tutta l'app (vedi `NcStrings`). |
| `override` | `NcTheme?` | — | Sostituisce l'intera `NcTheme` (colori, gradienti, glow…). |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
