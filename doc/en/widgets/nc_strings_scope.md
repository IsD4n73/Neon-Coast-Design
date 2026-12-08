# NcStringsScope

> System · `lib/src/theme/nc_strings.dart` · [index](../README.md) · [Italiano](../../widgets/nc_strings_scope.md)

Replaces the texts for the whole subtree. Rebuild it with different
`strings` (e.g. when the language changes, or after downloading them from a
server) and the widgets update immediately.

### When to use it
To pass from outside the texts the widgets show on their own (tooltips, "Confirm", month names, "Required field"…), and to change them while the app is running.

### Example
```dart
// Whole app, with a language switch at runtime
MaterialApp(
  builder: (context, child) => NcStringsScope(
    strings: lang == 'en' ? NcStrings.english : NcStrings.italian,
    child: child!,
  ),
);

// Only some texts, from your translations
NcStrings.english.copyWith(close: tr('close'), requiredField: tr('required'));

// In your own widgets
final s = context.ncStrings;
Text(s.pageOf(2, 9));
```

### Notes
- Precedence: the single widget's parameter → closest `NcStringsScope` → `NcThemeData.dark(strings:)` → Italian defaults.
- Some entries are functions (`pageOf`, `goToPage`, `remove`, `maxItems`, `heatLevel`, `rating`) because the text contains numbers or names.
- The "Related types" table below lists every entry with its default value. The defaults are Italian; `NcStrings.english` provides the English set.

## Parameters

| Parameter | Type | Default | Description |
|---|---|---|---|
| **`strings`** | `NcStrings` | _required_ | Texts to use in the subtree. |
| **`child`** | `` | _required_ | Content. |


## Related types and functions

### `NcStrings`

Every text the widgets show on their own (tooltips, default labels, states,
month names…). They are passed from outside:

* for the whole app with `NcThemeData.dark(strings: ...)`;
* for a subtree, or to change them at runtime, with `NcStringsScope`.

Each field has an Italian default, so you only override what you need:
`NcStrings(close: tr('close'), back: tr('back'))`. For English there is
`NcStrings.english`; for other languages start from either with `copyWith`
or build one from scratch with your own translations.

#### Parameters

| Parameter | Type | Default | Description |
|---|---|---|---|
| `back` | `String` | `'Indietro'` | Tooltip of the back arrow (NcAppBar). |
| `close` | `String` | `'Chiudi'` | Tooltip of the close X (NcAlert) and label of the dialog barrier. |
| `clear` | `String` | `'Svuota'` | Tooltip of the button that clears the search. |
| `confirm` | `String` | `'Conferma'` | Confirm button of showNcConfirm and of the calendar. |
| `cancel` | `String` | `'Annulla'` | Cancel button of showNcConfirm and of the calendar. |
| `loading` | `String` | `'Caricamento'` | Name of NcSpinner for screen readers. |
| `selectHint` | `String` | `'Seleziona…'` | Placeholder of NcSelect without a value. |
| `searchHint` | `String` | `'Cerca…'` | Placeholder of NcSearchField. |
| `increase` | `String` | `'Aumenta'` | Tooltip of the + of NcStepper. |
| `decrease` | `String` | `'Diminuisci'` | Tooltip of the − of NcStepper. |
| `pickDate` | `String` | `'Scegli una data'` | Default title of the calendar dialog. |
| `dateHint` | `String` | `'gg/mm/aaaa'` | Placeholder of NcDateField without a date. |
| `previousMonth` | `String` | `'Mese precedente'` | Tooltip of the calendar's "previous month" arrow. |
| `nextMonth` | `String` | `'Mese successivo'` | Tooltip of the calendar's "next month" arrow. |
| `months` | `List<String>` | `const ['Gennaio', 'Febbraio', 'Marzo', 'Aprile', 'Maggio', 'Giugno', 'Luglio', 'Agosto', 'Settembre', 'Ottobre', 'Novembre', 'Dicembre']` | 12 names, January to December. |
| `weekdays` | `List<String>` | `const ['L', 'M', 'M', 'G', 'V', 'S', 'D']` | 7 initials, Monday to Sunday. |
| `notificationApp` | `String` | `'Messaggi'` | Default app name in NcNotification and NcToast. |
| `notificationNow` | `String` | `'ora'` | Default time in NcNotification ("now"). |
| `objectives` | `String` | `'Obiettivi'` | Default title of NcChecklist. |
| `optional` | `String` | `'Facoltativo'` | Label of optional objectives in NcChecklist. |
| `you` | `String` | `'Tu'` | Label of the user's own row in NcLeaderboardRow. |
| `stepDone` | `String` | `'Completato'` | "Done" state of NcTimeline (screen readers). |
| `stepActive` | `String` | `'In corso'` | "In progress" state of NcTimeline (also shown as a visible label). |
| `stepPending` | `String` | `'Da fare'` | "To do" state of NcTimeline (screen readers). |
| `stepFailed` | `String` | `'Fallito'` | "Failed" state of NcTimeline (screen readers). |
| `requiredField` | `String` | `'Campo obbligatorio.'` | Message of empty form fields with isRequired. |
| `previousPage` | `String` | `'Pagina precedente'` | Tooltip of NcPagination's left arrow. |
| `nextPage` | `String` | `'Pagina successiva'` | Tooltip of NcPagination's right arrow. |
| `pageOf` | `String Function(int page, int total)` | `_itPageOf` | "Page X of Y": compact mode of NcPagination and screen readers. |
| `goToPage` | `String Function(int page)` | `_itGoToPage` | Name of the page numbers for screen readers. |
| `previousSlide` | `String` | `'Precedente'` | Tooltip of NcCarousel's left arrow. |
| `nextSlide` | `String` | `'Successiva'` | Tooltip of NcCarousel's right arrow. |
| `goToSlide` | `String Function(int slide)` | `_itGoToSlide` | Name of NcCarousel's diamond indicators for screen readers. |
| `expandMenu` | `String` | `'Espandi menu'` | Tooltip of the button that expands NcSideNav. |
| `collapseMenu` | `String` | `'Riduci menu'` | Tooltip of the button that collapses NcSideNav. |
| `breadcrumbs` | `String` | `'Percorso'` | Name of the NcBreadcrumbs region for screen readers. |
| `addImage` | `String` | `'Aggiungi immagine'` | Text of NcImageUpload's drop area. |
| `addImageHint` | `String` | `'PNG o JPG, fino a 10 MB'` | Secondary text of the empty drop area. |
| `uploading` | `String` | `'Caricamento…'` | Text of the uploading tile in NcImageUpload. |
| `addTagHint` | `String` | `'Aggiungi e premi Invio'` | Placeholder of NcTagInput with no tags. |
| `remove` | `String Function(String item)` | `_itRemove` | Tooltip of the X buttons that remove tags and images. |
| `maxItems` | `String Function(int max)` | `_itMaxItems` | Message when NcTagInput or NcImageUpload are full. |
| `heatLevel` | `String Function(int level, int max)` | `_itHeat` | Description of NcHeatLevel for screen readers. |
| `rating` | `String Function(num value, int max)` | `_itRating` | Value of NcRatingInput for screen readers. |


---
_Page generated by `tool/docgen` from the code, `doc_src/widgets.en.md` and `doc_src/api.en.md`: edit those files and regenerate._
