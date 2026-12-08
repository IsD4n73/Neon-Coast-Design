# NcChecklist

> Dati · `lib/src/widgets/nc_content.dart` · [indice](../README.md) · [English](../en/widgets/nc_checklist.md)

Elenco di obiettivi con avanzamento. Gli obiettivi facoltativi non
contano nel totale.

### Quando usarlo
Per obiettivi con avanzamento. I facoltativi non contano nel totale.

### Esempio
```dart
NcChecklist(
  onToggle: (i) => setState(() => done[i] = !done[i]),
  items: [
    NcChecklistItem(label: 'Arriva al molo', done: done[0]),
    NcChecklistItem(label: 'Finisci in 5 minuti', done: done[1], optional: true, detail: r'+$5,000'),
  ],
)
```

### Testi
`NcStrings.objectives` (titolo di default), `optional`.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`items`** | `List<NcChecklistItem>` | _obbligatorio_ | Voci da mostrare. |
| `title` | `String?` | — | Titolo. |
| `onToggle` | `ValueChanged<int>?` | — | Se presente, gli obiettivi si possono spuntare a mano. |


## Tipi e funzioni collegati

### `NcChecklistItem`

Obiettivo di `NcChecklist`.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`label`** | `String` | _obbligatorio_ | Testo dell'etichetta. |
| `done` | `bool` | `false` | Obiettivo completato (spuntato e barrato). |
| `optional` | `bool` | `false` | Facoltativo: non conta nel totale. |
| `detail` | `String?` | — | Testo a destra, es. "2/3" o "+$500". |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
