# NcDateField

> Moduli · `lib/src/widgets/nc_date_picker.dart` · [indice](../README.md) · [English](../en/widgets/nc_date_field.md)

Campo data: sembra un input, al tocco apre `showNcDatePicker`.

### Quando usarlo
Per inserire una data: tocca il campo e si apre il calendario in un dialogo. Dentro un `Form` usa `NcDateFormField`.

### Esempio
```dart
NcDateField(
  label: 'Data di nascita',
  value: birth,
  firstDate: DateTime(1940),
  lastDate: DateTime.now(),
  onChanged: (d) => setState(() => birth = d),
)

// Oppure solo il dialogo
final d = await showNcDatePicker(context, initialDate: DateTime.now());
```

### Testi
`NcStrings.dateHint`, `pickDate`, `confirm`, `cancel`, `months`, `weekdays`, `previousMonth`, `nextMonth`.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`value`** | `DateTime?` | _obbligatorio_ | Valore corrente. |
| **`onChanged`** | `ValueChanged<DateTime>?` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `hint` | `String?` | — | Testo segnaposto quando il campo è vuoto. Default da `NcStrings` dove previsto. |
| `helperText` | `String?` | — | Testo d'aiuto sotto il controllo. |
| `errorText` | `String?` | — | Messaggio d'errore: se presente il controllo diventa rosso. |
| `firstDate` | `DateTime?` | — | Prima data selezionabile. |
| `lastDate` | `DateTime?` | — | Ultima data selezionabile. |
| `format` | `String Function(DateTime)` | `ncFormatDate` | Converte il valore in testo. |


## Tipi e funzioni collegati

### `showNcDatePicker`

Apre il calendario in un `NcDialog`. Restituisce la data o null.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`context`** _(posizionale)_ | `BuildContext` | _obbligatorio_ | `BuildContext` da cui aprire l'overlay. |
| `initialDate` | `DateTime?` | — | Data selezionata all'apertura. |
| `firstDate` | `DateTime?` | — | Prima data selezionabile. |
| `lastDate` | `DateTime?` | — | Ultima data selezionabile. |
| `title` | `String?` | — | Titolo. |
| `confirmLabel` | `String?` | — | Testo del bottone di conferma. Default `NcStrings.confirm`. |
| `cancelLabel` | `String?` | — | Testo del bottone di annullamento. Default `NcStrings.cancel`. |
| `names` | `NcDateNames?` | — | Nomi di mesi e giorni. Default da `NcStrings`. |


### `ncFormatDate`

Formato breve gg/mm/aaaa.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`d`** _(posizionale)_ | `DateTime` | _obbligatorio_ | Data da formattare. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
