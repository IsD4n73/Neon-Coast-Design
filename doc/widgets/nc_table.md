# NcTable

> Dati · `lib/src/widgets/nc_data.dart` · [indice](../README.md) · [English](../en/widgets/nc_table.md)

Tabella semplice: intestazione condensata, righe con divisori e hover.
Le celle possono essere stringhe o widget.

### Quando usarlo
Per dati tabellari brevi (movimenti, elenchi con più colonne). Per elenchi lunghi aggiungi `NcPagination`.

### Esempio
```dart
NcTable(
  columns: const [
    NcTableColumn('Data', width: 64),
    NcTableColumn('Movimento', flex: 3),
    NcTableColumn('Importo', flex: 2, numeric: true),
  ],
  rows: [
    ['12/11', 'Vendita pickup', '+\$42,000'],
    ['10/11', 'Riparazioni', Text('−\$3,200', style: TextStyle(color: NcColors.danger))],
  ],
  onRowTap: openRow,
)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`columns`** | `List<NcTableColumn>` | _obbligatorio_ | Colonne. |
| **`rows`** | `List<List<Object>>` | _obbligatorio_ | Righe: ogni riga è una lista di celle (`String` o `Widget`). |
| `onRowTap` | `ValueChanged<int>?` | — | Chiamato al tocco di una riga con il suo indice. |
| `highlightRow` | `int?` | — | Indice della riga da evidenziare (es. "tu"). |


## Tipi e funzioni collegati

### `NcTableColumn`

Colonna di `NcTable`.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`label`** _(posizionale)_ | `String` | _obbligatorio_ | Testo dell'etichetta. |
| `flex` | `int` | `1` | Peso della colonna nella larghezza. |
| `numeric` | `bool` | `false` | Allinea a destra (numeri, prezzi). |
| `width` | `double?` | — | Larghezza fissa; ha la precedenza su `flex`. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
