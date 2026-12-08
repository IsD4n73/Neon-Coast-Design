# NcShadows

> Sistema · `lib/src/tokens/nc_spacing.dart` · [indice](../README.md) · [English](../en/widgets/nc_shadows.md)

Ombre del sistema: soft per i pannelli, lift per hover, glow per l'alone neon.

### Quando usarlo
Per ombre coerenti con il sistema nei tuoi widget: `NcShadows.soft` per i pannelli, `NcShadows.lift` per hover, `NcShadows.glow(colore)` per l'alone neon (spento se `intensity` ≤ 0).

### Esempio
```dart
Container(
  decoration: BoxDecoration(
    boxShadow: NcShadows.glow(context.nc.primary, intensity: context.nc.glowIntensity),
  ),
);
```

## `NcShadows.glow(…)`

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`color`** _(posizionale)_ | `Color` | _obbligatorio_ | Colore principale; default dal tema. |
| `intensity` | `double` | `1` | Forza dell'alone; ≤ 0 non disegna nulla. |

## `NcShadows.pinkGlow(…)`

_Nessun parametro._

## `NcShadows.tealGlow(…)`

_Nessun parametro._


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
