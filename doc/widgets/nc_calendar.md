# NcCalendar

> Moduli · `lib/src/widgets/nc_date_picker.dart` · [indice](../README.md) · [English](../en/widgets/nc_calendar.md)

Calendario mensile: settimana da lunedì, giorno scelto pieno primario,
oggi bordato, giorni fuori intervallo attenuati e non selezionabili.

### Quando usarlo
Calendario mensile da inserire direttamente nella pagina (prenotazioni, eventi). Per un campo compatto usa `NcDateField`.

### Esempio
```dart
NcCalendar(
  selected: day,
  firstDate: DateTime.now(),
  onChanged: (d) => setState(() => day = d),
)
```

### Note
- Settimana da lunedì. Oggi è bordato di rosa; i giorni fuori da `firstDate`–`lastDate` sono attenuati e non selezionabili.
- Mesi e giorni vengono da `NcStrings` (`months`, `weekdays`); `names` li sostituisce solo per questo calendario.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`selected`** | `DateTime?` | _obbligatorio_ | Indice o valore selezionato. |
| **`onChanged`** | `ValueChanged<DateTime>` | _obbligatorio_ | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `firstDate` | `DateTime?` | — | Prima data selezionabile. |
| `lastDate` | `DateTime?` | — | Ultima data selezionabile. |
| `names` | `NcDateNames?` | — | Null = mesi e giorni da NcStrings. |


## Tipi e funzioni collegati

### `NcDateNames`

Nomi usati da calendario e campo data. Default italiani, sostituibili.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `months` | `List<String>` | `const ['Gennaio', 'Febbraio', 'Marzo', 'Aprile', 'Maggio', 'Giugno', 'Luglio', 'Agosto', 'Settembre', 'Ottobre', 'Novembre', 'Dicembre']` | 12 nomi, da gennaio a dicembre. |
| `weekdays` | `List<String>` | `const ['L', 'M', 'M', 'G', 'V', 'S', 'D']` | Iniziali da lunedì a domenica. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
