# NcSelect

> Moduli · `lib/src/widgets/nc_select.dart` · [indice](../README.md) · [English](../en/widgets/nc_select.md)

Menu a tendina squadrato.

### Quando usarlo
Per scegliere una voce tra 4 o più. Per 2–4 opzioni sempre visibili usa `NcSegmented` o `NcRadio`.

### Esempio
```dart
NcSelect<String>(
  label: 'Piattaforma',
  value: platform,
  onChanged: (v) => setState(() => platform = v),
  items: const [
    NcSelectItem(value: 'pc', label: 'PC', icon: Icons.computer_outlined),
    NcSelectItem(value: 'console', label: 'Console', description: 'Ultima generazione'),
  ],
)
```

### Comportamento
- La tendina si apre sotto il campo, larga quanto il campo; si chiude scegliendo, toccando fuori o con Esc.
- La voce scelta ha la barra rosa a sinistra e la spunta.

### Testi
`NcStrings.selectHint` (segnaposto di default).

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`items`** | `List<NcSelectItem<T>>` | _obbligatorio_ | Voci da mostrare. |
| **`value`** | `T?` | _obbligatorio_ | Valore corrente. |
| **`onChanged`** | `ValueChanged<T>?` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `hint` | `String?` | — | Testo segnaposto quando il campo è vuoto. Default da `NcStrings` dove previsto. |
| `helperText` | `String?` | — | Testo d'aiuto sotto il controllo. |
| `errorText` | `String?` | — | Messaggio d'errore: se presente il controllo diventa rosso. |
| `icon` | `IconData?` | — | Icona. |


## Tipi e funzioni collegati

### `NcSelectItem`

Una voce di `NcSelect`.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`value`** | `T` | _obbligatorio_ | Valore restituito da onChanged quando si sceglie questa voce. |
| **`label`** | `String` | _obbligatorio_ | Testo della voce, mostrato anche nel campo quando è scelta. |
| `icon` | `IconData?` | — | Icona. |
| `description` | `String?` | — | Testo secondario sotto l'etichetta. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
