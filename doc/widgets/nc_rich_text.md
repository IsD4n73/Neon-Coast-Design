# NcRichText

> Testo e marchio · `lib/src/widgets/nc_brand.dart` · [indice](../README.md) · [English](../en/widgets/nc_rich_text.md)

Paragrafo piccolo con link sottolineati in linea
(es. "Accetti i nostri Termini e la Privacy Policy").

### Quando usarlo
Per un paragrafo piccolo con link in linea (termini, privacy, "scopri di più").

### Esempio
```dart
NcRichText([
  const NcSpan('Continuando accetti i nostri '),
  NcSpan.link('Termini', () => openTerms()),
  const NcSpan(' e la '),
  NcSpan.link('Privacy Policy', () => openPrivacy()),
  const NcSpan('.'),
])
```

### Note
- I link sono sottolineati, hanno il cursore a mano e sono annunciati come link agli screen reader.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`spans`** _(posizionale)_ | `List<NcSpan>` | _obbligatorio_ | Pezzi di testo: normali (`NcSpan`) o link (`NcSpan.link`). |
| `textAlign` | `TextAlign` | `TextAlign.center` | Allineamento del testo. |
| `style` | `TextStyle?` | — | Stile del testo; default dal tema. |


## Tipi e funzioni collegati

### `NcSpan`

Un pezzo di `NcRichText`: testo normale o link sottolineato.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`text`** _(posizionale)_ | `String` | _obbligatorio_ | Testo. |

#### Costruttore `NcSpan.link`

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`text`** _(posizionale)_ | `String` | _obbligatorio_ | Testo. |
| **`onTap`** _(posizionale)_ | `VoidCallback?` | _obbligatorio_ | Chiamato al tocco. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
