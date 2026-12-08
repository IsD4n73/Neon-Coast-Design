import 'package:flutter/widgets.dart';

import 'nc_theme.dart';

String _itPageOf(int page, int total) => 'Pagina $page di $total';
String _enPageOf(int page, int total) => 'Page $page of $total';
String _itGoToPage(int page) => 'Vai a pagina $page';
String _enGoToPage(int page) => 'Go to page $page';
String _itGoToSlide(int slide) => 'Vai alla slide $slide';
String _enGoToSlide(int slide) => 'Go to slide $slide';
String _itHeat(int level, int max) => 'Livello $level su $max';
String _enHeat(int level, int max) => 'Level $level of $max';
String _itRating(num value, int max) => '$value stelle su $max';
String _enRating(num value, int max) => '$value of $max stars';
String _itRemove(String item) => 'Rimuovi $item';
String _enRemove(String item) => 'Remove $item';
String _itMaxItems(int max) => 'Massimo $max';
String _enMaxItems(int max) => 'Maximum $max';

/// Tutti i testi che i widget mostrano da soli (tooltip, etichette di
/// default, stati, nomi dei mesi…). Si passano dall'esterno:
///
/// * per tutta l'app con `NcThemeData.dark(strings: ...)`;
/// * per un sottoalbero, o per cambiarli a runtime, con [NcStringsScope].
///
/// Ogni campo ha un default italiano, quindi basta sovrascrivere quelli che
/// servono: `NcStrings(close: tr('close'), back: tr('back'))`. Per l'inglese
/// c'è [NcStrings.english]; per altre lingue si parte da uno dei due con
/// [copyWith] o si costruisce da zero con le proprie traduzioni.
@immutable
class NcStrings {
  const NcStrings({
    this.back = 'Indietro',
    this.close = 'Chiudi',
    this.clear = 'Svuota',
    this.confirm = 'Conferma',
    this.cancel = 'Annulla',
    this.loading = 'Caricamento',
    this.selectHint = 'Seleziona…',
    this.searchHint = 'Cerca…',
    this.increase = 'Aumenta',
    this.decrease = 'Diminuisci',
    this.pickDate = 'Scegli una data',
    this.dateHint = 'gg/mm/aaaa',
    this.previousMonth = 'Mese precedente',
    this.nextMonth = 'Mese successivo',
    this.months = const [
      'Gennaio', 'Febbraio', 'Marzo', 'Aprile', 'Maggio', 'Giugno',
      'Luglio', 'Agosto', 'Settembre', 'Ottobre', 'Novembre', 'Dicembre',
    ],
    this.weekdays = const ['L', 'M', 'M', 'G', 'V', 'S', 'D'],
    this.notificationApp = 'Messaggi',
    this.notificationNow = 'ora',
    this.objectives = 'Obiettivi',
    this.optional = 'Facoltativo',
    this.you = 'Tu',
    this.stepDone = 'Completato',
    this.stepActive = 'In corso',
    this.stepPending = 'Da fare',
    this.stepFailed = 'Fallito',
    this.requiredField = 'Campo obbligatorio.',
    this.previousPage = 'Pagina precedente',
    this.nextPage = 'Pagina successiva',
    this.pageOf = _itPageOf,
    this.goToPage = _itGoToPage,
    this.previousSlide = 'Precedente',
    this.nextSlide = 'Successiva',
    this.goToSlide = _itGoToSlide,
    this.expandMenu = 'Espandi menu',
    this.collapseMenu = 'Riduci menu',
    this.breadcrumbs = 'Percorso',
    this.addImage = 'Aggiungi immagine',
    this.addImageHint = 'PNG o JPG, fino a 10 MB',
    this.uploading = 'Caricamento…',
    this.addTagHint = 'Aggiungi e premi Invio',
    this.remove = _itRemove,
    this.maxItems = _itMaxItems,
    this.heatLevel = _itHeat,
    this.rating = _itRating,
  });

  /// Tooltip della freccia indietro (NcAppBar).
  final String back;
  /// Tooltip della X di chiusura (NcAlert) ed etichetta dello sfondo dei dialoghi.
  final String close;
  /// Tooltip del pulsante che svuota la ricerca.
  final String clear;
  /// Bottone di conferma di showNcConfirm e del calendario.
  final String confirm;
  /// Bottone di annullamento di showNcConfirm e del calendario.
  final String cancel;
  /// Nome di NcSpinner per gli screen reader.
  final String loading;
  /// Segnaposto di NcSelect senza valore.
  final String selectHint;
  /// Segnaposto di NcSearchField.
  final String searchHint;
  /// Tooltip del + di NcStepper.
  final String increase;
  /// Tooltip del − di NcStepper.
  final String decrease;
  /// Titolo di default del dialogo calendario.
  final String pickDate;
  /// Segnaposto di NcDateField senza data.
  final String dateHint;
  /// Tooltip della freccia "mese precedente" del calendario.
  final String previousMonth;
  /// Tooltip della freccia "mese successivo" del calendario.
  final String nextMonth;

  /// 12 nomi, da gennaio a dicembre.
  final List<String> months;

  /// 7 iniziali, da lunedì a domenica.
  final List<String> weekdays;
  /// Nome dell'app di default in NcNotification e NcToast.
  final String notificationApp;
  /// Orario di default in NcNotification ("ora").
  final String notificationNow;
  /// Titolo di default di NcChecklist.
  final String objectives;
  /// Etichetta degli obiettivi facoltativi di NcChecklist.
  final String optional;
  /// Etichetta della riga dell'utente in NcLeaderboardRow.
  final String you;
  /// Stato "fatto" di NcTimeline (screen reader).
  final String stepDone;
  /// Stato "in corso" di NcTimeline (anche come etichetta visibile).
  final String stepActive;
  /// Stato "da fare" di NcTimeline (screen reader).
  final String stepPending;
  /// Stato "fallito" di NcTimeline (screen reader).
  final String stepFailed;
  /// Messaggio dei campi form con isRequired vuoti.
  final String requiredField;
  /// Tooltip della freccia sinistra di NcPagination.
  final String previousPage;
  /// Tooltip della freccia destra di NcPagination.
  final String nextPage;
  /// "Pagina X di Y": modalità compatta di NcPagination e screen reader.
  final String Function(int page, int total) pageOf;
  /// Nome dei numeri di pagina per gli screen reader.
  final String Function(int page) goToPage;
  /// Tooltip della freccia sinistra di NcCarousel.
  final String previousSlide;
  /// Tooltip della freccia destra di NcCarousel.
  final String nextSlide;
  /// Nome dei rombi indicatori di NcCarousel per gli screen reader.
  final String Function(int slide) goToSlide;
  /// Tooltip del pulsante che espande NcSideNav.
  final String expandMenu;
  /// Tooltip del pulsante che riduce NcSideNav.
  final String collapseMenu;
  /// Nome della regione NcBreadcrumbs per gli screen reader.
  final String breadcrumbs;
  /// Testo dell'area di caricamento di NcImageUpload.
  final String addImage;
  /// Testo secondario dell'area di caricamento vuota.
  final String addImageHint;
  /// Testo della casella in caricamento di NcImageUpload.
  final String uploading;
  /// Segnaposto di NcTagInput senza tag.
  final String addTagHint;
  /// Tooltip delle X che rimuovono tag e immagini.
  final String Function(String item) remove;
  /// Messaggio quando NcTagInput o NcImageUpload sono pieni.
  final String Function(int max) maxItems;
  /// Descrizione di NcHeatLevel per gli screen reader.
  final String Function(int level, int max) heatLevel;
  /// Valore di NcRatingInput per gli screen reader.
  final String Function(num value, int max) rating;

  static const italian = NcStrings();

  static const english = NcStrings(
    back: 'Back',
    close: 'Close',
    clear: 'Clear',
    confirm: 'Confirm',
    cancel: 'Cancel',
    loading: 'Loading',
    selectHint: 'Select…',
    searchHint: 'Search…',
    increase: 'Increase',
    decrease: 'Decrease',
    pickDate: 'Pick a date',
    dateHint: 'dd/mm/yyyy',
    previousMonth: 'Previous month',
    nextMonth: 'Next month',
    months: [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ],
    weekdays: ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
    notificationApp: 'Messages',
    notificationNow: 'now',
    objectives: 'Objectives',
    optional: 'Optional',
    you: 'You',
    stepDone: 'Done',
    stepActive: 'In progress',
    stepPending: 'To do',
    stepFailed: 'Failed',
    requiredField: 'Required field.',
    previousPage: 'Previous page',
    nextPage: 'Next page',
    pageOf: _enPageOf,
    goToPage: _enGoToPage,
    previousSlide: 'Previous',
    nextSlide: 'Next',
    goToSlide: _enGoToSlide,
    expandMenu: 'Expand menu',
    collapseMenu: 'Collapse menu',
    breadcrumbs: 'Breadcrumbs',
    addImage: 'Add image',
    addImageHint: 'PNG or JPG, up to 10 MB',
    uploading: 'Uploading…',
    addTagHint: 'Type and press Enter',
    remove: _enRemove,
    maxItems: _enMaxItems,
    heatLevel: _enHeat,
    rating: _enRating,
  );

  NcStrings copyWith({
    String? back,
    String? close,
    String? clear,
    String? confirm,
    String? cancel,
    String? loading,
    String? selectHint,
    String? searchHint,
    String? increase,
    String? decrease,
    String? pickDate,
    String? dateHint,
    String? previousMonth,
    String? nextMonth,
    List<String>? months,
    List<String>? weekdays,
    String? notificationApp,
    String? notificationNow,
    String? objectives,
    String? optional,
    String? you,
    String? stepDone,
    String? stepActive,
    String? stepPending,
    String? stepFailed,
    String? requiredField,
    String? previousPage,
    String? nextPage,
    String Function(int page, int total)? pageOf,
    String Function(int page)? goToPage,
    String? previousSlide,
    String? nextSlide,
    String Function(int slide)? goToSlide,
    String? expandMenu,
    String? collapseMenu,
    String? breadcrumbs,
    String? addImage,
    String? addImageHint,
    String? uploading,
    String? addTagHint,
    String Function(String item)? remove,
    String Function(int max)? maxItems,
    String Function(int level, int max)? heatLevel,
    String Function(num value, int max)? rating,
  }) =>
      NcStrings(
        back: back ?? this.back,
        close: close ?? this.close,
        clear: clear ?? this.clear,
        confirm: confirm ?? this.confirm,
        cancel: cancel ?? this.cancel,
        loading: loading ?? this.loading,
        selectHint: selectHint ?? this.selectHint,
        searchHint: searchHint ?? this.searchHint,
        increase: increase ?? this.increase,
        decrease: decrease ?? this.decrease,
        pickDate: pickDate ?? this.pickDate,
        dateHint: dateHint ?? this.dateHint,
        previousMonth: previousMonth ?? this.previousMonth,
        nextMonth: nextMonth ?? this.nextMonth,
        months: months ?? this.months,
        weekdays: weekdays ?? this.weekdays,
        notificationApp: notificationApp ?? this.notificationApp,
        notificationNow: notificationNow ?? this.notificationNow,
        objectives: objectives ?? this.objectives,
        optional: optional ?? this.optional,
        you: you ?? this.you,
        stepDone: stepDone ?? this.stepDone,
        stepActive: stepActive ?? this.stepActive,
        stepPending: stepPending ?? this.stepPending,
        stepFailed: stepFailed ?? this.stepFailed,
        requiredField: requiredField ?? this.requiredField,
        previousPage: previousPage ?? this.previousPage,
        nextPage: nextPage ?? this.nextPage,
        pageOf: pageOf ?? this.pageOf,
        goToPage: goToPage ?? this.goToPage,
        previousSlide: previousSlide ?? this.previousSlide,
        nextSlide: nextSlide ?? this.nextSlide,
        goToSlide: goToSlide ?? this.goToSlide,
        expandMenu: expandMenu ?? this.expandMenu,
        collapseMenu: collapseMenu ?? this.collapseMenu,
        breadcrumbs: breadcrumbs ?? this.breadcrumbs,
        addImage: addImage ?? this.addImage,
        addImageHint: addImageHint ?? this.addImageHint,
        uploading: uploading ?? this.uploading,
        addTagHint: addTagHint ?? this.addTagHint,
        remove: remove ?? this.remove,
        maxItems: maxItems ?? this.maxItems,
        heatLevel: heatLevel ?? this.heatLevel,
        rating: rating ?? this.rating,
      );

  /// Testi in uso: prima [NcStringsScope] più vicino, poi quelli del tema,
  /// infine i default italiani.
  static NcStrings of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<NcStringsScope>()?.strings ??
      NcTheme.of(context).strings;
}

/// Sostituisce i testi per tutto il sottoalbero. Ricostruendolo con altri
/// [strings] (es. al cambio lingua, o dopo averli scaricati da un server) i
/// widget si aggiornano subito.
class NcStringsScope extends InheritedWidget {
  const NcStringsScope({super.key, required this.strings, required super.child});

  /// Testi da usare nel sottoalbero.
  final NcStrings strings;

  @override
  bool updateShouldNotify(NcStringsScope oldWidget) => !identical(strings, oldWidget.strings);
}

extension NcStringsContext on BuildContext {
  NcStrings get ncStrings => NcStrings.of(this);
}
