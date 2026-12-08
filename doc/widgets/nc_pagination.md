# NcPagination

> Navigazione · `lib/src/widgets/nc_navigation.dart` · [indice](../README.md) · [English](../en/widgets/nc_pagination.md)

Paginazione: frecce, numeri di pagina con "…" e pagina corrente piena.
Con `compact` mostra solo "Pagina X di Y" tra le frecce.

### Quando usarlo
Per elenchi lunghi divisi in pagine. Su schermi stretti usa `compact: true`.

### Esempio
```dart
NcPagination(page: page, totalPages: 12, onChanged: (p) => setState(() => page = p))
```

### Comportamento
- Con poche pagine (fino a `2 × siblings + 5`) le mostra tutte; altrimenti prima, ultima e vicine alla corrente, con "…".
- `NcPagination.pagesFor(page, total, siblings)` restituisce la stessa lista, utile per test o layout personalizzati.

### Testi
`NcStrings.previousPage`, `nextPage`, `pageOf`, `goToPage`.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`page`** | `int` | _obbligatorio_ | Pagina corrente, da 1. |
| **`totalPages`** | `int` | _obbligatorio_ | Numero totale di pagine. |
| **`onChanged`** | `ValueChanged<int>` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `siblings` | `int` | `1` | Quante pagine mostrare ai lati della corrente. |
| `compact` | `bool` | `false` | Versione più compatta. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
