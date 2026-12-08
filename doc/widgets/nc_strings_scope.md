# NcStringsScope

> Sistema · `lib/src/theme/nc_strings.dart` · [indice](../README.md) · [English](../en/widgets/nc_strings_scope.md)

Sostituisce i testi per tutto il sottoalbero. Ricostruendolo con altri
`strings` (es. al cambio lingua, o dopo averli scaricati da un server) i
widget si aggiornano subito.

### Quando usarlo
Per passare dall'esterno i testi che i widget mostrano da soli (tooltip, "Conferma", mesi, "Campo obbligatorio"…), e per cambiarli mentre l'app è aperta.

### Esempio
```dart
// Tutta l'app, con cambio lingua a runtime
MaterialApp(
  builder: (context, child) => NcStringsScope(
    strings: lang == 'en' ? NcStrings.english : NcStrings.italian,
    child: child!,
  ),
);

// Solo alcuni testi, dalle tue traduzioni
NcStrings.italian.copyWith(close: tr('close'), requiredField: tr('required'));

// Nei tuoi widget
final s = context.ncStrings;
Text(s.pageOf(2, 9));
```

### Note
- Ordine di precedenza: parametro del singolo widget → `NcStringsScope` più vicino → `NcThemeData.dark(strings:)` → default italiani.
- Alcune voci sono funzioni (`pageOf`, `goToPage`, `remove`, `maxItems`, `heatLevel`, `rating`) perché il testo contiene numeri o nomi.
- La tabella "Tipi collegati" qui sotto elenca tutte le voci con il loro default italiano.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`strings`** | `NcStrings` | _obbligatorio_ | Testi da usare nel sottoalbero. |
| **`child`** | `` | _obbligatorio_ | Contenuto. |


## Tipi e funzioni collegati

### `NcStrings`

Tutti i testi che i widget mostrano da soli (tooltip, etichette di
default, stati, nomi dei mesi…). Si passano dall'esterno:

* per tutta l'app con `NcThemeData.dark(strings: ...)`;
* per un sottoalbero, o per cambiarli a runtime, con `NcStringsScope`.

Ogni campo ha un default italiano, quindi basta sovrascrivere quelli che
servono: `NcStrings(close: tr('close'), back: tr('back'))`. Per l'inglese
c'è `NcStrings.english`; per altre lingue si parte da uno dei due con
`copyWith` o si costruisce da zero con le proprie traduzioni.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `back` | `String` | `'Indietro'` | Tooltip della freccia indietro (NcAppBar). |
| `close` | `String` | `'Chiudi'` | Tooltip della X di chiusura (NcAlert) ed etichetta dello sfondo dei dialoghi. |
| `clear` | `String` | `'Svuota'` | Tooltip del pulsante che svuota la ricerca. |
| `confirm` | `String` | `'Conferma'` | Bottone di conferma di showNcConfirm e del calendario. |
| `cancel` | `String` | `'Annulla'` | Bottone di annullamento di showNcConfirm e del calendario. |
| `loading` | `String` | `'Caricamento'` | Nome di NcSpinner per gli screen reader. |
| `selectHint` | `String` | `'Seleziona…'` | Segnaposto di NcSelect senza valore. |
| `searchHint` | `String` | `'Cerca…'` | Segnaposto di NcSearchField. |
| `increase` | `String` | `'Aumenta'` | Tooltip del + di NcStepper. |
| `decrease` | `String` | `'Diminuisci'` | Tooltip del − di NcStepper. |
| `pickDate` | `String` | `'Scegli una data'` | Titolo di default del dialogo calendario. |
| `dateHint` | `String` | `'gg/mm/aaaa'` | Segnaposto di NcDateField senza data. |
| `previousMonth` | `String` | `'Mese precedente'` | Tooltip della freccia "mese precedente" del calendario. |
| `nextMonth` | `String` | `'Mese successivo'` | Tooltip della freccia "mese successivo" del calendario. |
| `months` | `List<String>` | `const ['Gennaio', 'Febbraio', 'Marzo', 'Aprile', 'Maggio', 'Giugno', 'Luglio', 'Agosto', 'Settembre', 'Ottobre', 'Novembre', 'Dicembre']` | 12 nomi, da gennaio a dicembre. |
| `weekdays` | `List<String>` | `const ['L', 'M', 'M', 'G', 'V', 'S', 'D']` | 7 iniziali, da lunedì a domenica. |
| `notificationApp` | `String` | `'Messaggi'` | Nome dell'app di default in NcNotification e NcToast. |
| `notificationNow` | `String` | `'ora'` | Orario di default in NcNotification ("ora"). |
| `objectives` | `String` | `'Obiettivi'` | Titolo di default di NcChecklist. |
| `optional` | `String` | `'Facoltativo'` | Etichetta degli obiettivi facoltativi di NcChecklist. |
| `you` | `String` | `'Tu'` | Etichetta della riga dell'utente in NcLeaderboardRow. |
| `stepDone` | `String` | `'Completato'` | Stato "fatto" di NcTimeline (screen reader). |
| `stepActive` | `String` | `'In corso'` | Stato "in corso" di NcTimeline (anche come etichetta visibile). |
| `stepPending` | `String` | `'Da fare'` | Stato "da fare" di NcTimeline (screen reader). |
| `stepFailed` | `String` | `'Fallito'` | Stato "fallito" di NcTimeline (screen reader). |
| `requiredField` | `String` | `'Campo obbligatorio.'` | Messaggio dei campi form con isRequired vuoti. |
| `previousPage` | `String` | `'Pagina precedente'` | Tooltip della freccia sinistra di NcPagination. |
| `nextPage` | `String` | `'Pagina successiva'` | Tooltip della freccia destra di NcPagination. |
| `pageOf` | `String Function(int page, int total)` | `_itPageOf` | "Pagina X di Y": modalità compatta di NcPagination e screen reader. |
| `goToPage` | `String Function(int page)` | `_itGoToPage` | Nome dei numeri di pagina per gli screen reader. |
| `previousSlide` | `String` | `'Precedente'` | Tooltip della freccia sinistra di NcCarousel. |
| `nextSlide` | `String` | `'Successiva'` | Tooltip della freccia destra di NcCarousel. |
| `goToSlide` | `String Function(int slide)` | `_itGoToSlide` | Nome dei rombi indicatori di NcCarousel per gli screen reader. |
| `expandMenu` | `String` | `'Espandi menu'` | Tooltip del pulsante che espande NcSideNav. |
| `collapseMenu` | `String` | `'Riduci menu'` | Tooltip del pulsante che riduce NcSideNav. |
| `breadcrumbs` | `String` | `'Percorso'` | Nome della regione NcBreadcrumbs per gli screen reader. |
| `addImage` | `String` | `'Aggiungi immagine'` | Testo dell'area di caricamento di NcImageUpload. |
| `addImageHint` | `String` | `'PNG o JPG, fino a 10 MB'` | Testo secondario dell'area di caricamento vuota. |
| `uploading` | `String` | `'Caricamento…'` | Testo della casella in caricamento di NcImageUpload. |
| `addTagHint` | `String` | `'Aggiungi e premi Invio'` | Segnaposto di NcTagInput senza tag. |
| `remove` | `String Function(String item)` | `_itRemove` | Tooltip delle X che rimuovono tag e immagini. |
| `maxItems` | `String Function(int max)` | `_itMaxItems` | Messaggio quando NcTagInput o NcImageUpload sono pieni. |
| `heatLevel` | `String Function(int level, int max)` | `_itHeat` | Descrizione di NcHeatLevel per gli screen reader. |
| `rating` | `String Function(num value, int max)` | `_itRating` | Valore di NcRatingInput per gli screen reader. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
