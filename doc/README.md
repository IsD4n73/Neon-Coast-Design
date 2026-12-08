# Neon Coast UI · Documentazione dei widget

[English version](en/README.md)

Una pagina per widget: a cosa serve, esempio, parametri (letti dal codice), comportamento e testi usati.
Per token, tema e testi dall'esterno vedi il [README del package](../README.md).

## Sistema

| Widget | Descrizione |
|---|---|
| [`NcThemeData`](widgets/nc_theme_data.md) | Costruisce un `ThemeData` Material 3 completo in stile Neon Coast. |
| [`NcStringsScope`](widgets/nc_strings_scope.md) | Sostituisce i testi per tutto il sottoalbero. Include `NcStrings`. |
| [`NcShadows`](widgets/nc_shadows.md) | Ombre del sistema: soft per i pannelli, lift per hover, glow per l'alone neon. |

## Testo e marchio

| Widget | Descrizione |
|---|---|
| [`NcSectionTitle`](widgets/nc_section_title.md) | Titolo di sezione: kicker col rombo e titolo condensato maiuscolo. |
| [`NcGradientText`](widgets/nc_gradient_text.md) | Testo riempito con un gradiente (di default il tramonto del tema). |
| [`NcBrandMark`](widgets/nc_brand_mark.md) | Marchio/kicker: rombo dorato + etichetta maiuscola nel colore primario. Include `NcDiamond`. |
| [`NcDividerText`](widgets/nc_divider_text.md) | Divisore orizzontale con un'etichetta al centro (es. |
| [`NcRichText`](widgets/nc_rich_text.md) | Paragrafo piccolo con link sottolineati in linea (es. Include `NcSpan`. |
| [`NcLink`](widgets/nc_link.md) | Link testuale isolato (es. |
| [`NcTextToggle`](widgets/nc_text_toggle.md) | Selettore testuale tra poche opzioni: "Telefono / Email". |

## Bottoni e azioni

| Widget | Descrizione |
|---|---|
| [`NcButton`](widgets/nc_button.md) | Bottone piatto e squadrato con testo condensato maiuscolo. |
| [`NcIconButton`](widgets/nc_icon_button.md) | Bottone quadrato con sola icona, per barre e toolbar. |
| [`NcChip`](widgets/nc_chip.md) | Chip selezionabile per filtri e categorie. |
| [`NcBadge`](widgets/nc_badge.md) | Etichetta compatta (es. |

## Contenitori e contenuti

| Widget | Descrizione |
|---|---|
| [`NcCard`](widgets/nc_card.md) | Pannello piatto con bordo sottile. |
| [`NcMediaCard`](widgets/nc_media_card.md) | Card con immagine a tutta superficie e testo sovrapposto in basso (veicoli, proprietà, luoghi). |
| [`NcListTile`](widgets/nc_list_tile.md) | Riga impostazioni: icona, titolo, sottotitolo, controllo a destra. |
| [`NcAvatar`](widgets/nc_avatar.md) | Avatar quadrato (default) o tondo, con bordo opzionale e indicatore "online". |
| [`NcAccordion`](widgets/nc_accordion.md) | Sezioni che si aprono e si chiudono. Include `NcAccordionItem`. |
| [`NcSunsetBackground`](widgets/nc_sunset_background.md) | Sfondo illustrato: cielo al tramonto, sole a strisce retrò, oceano con riflessi e silhouette di palme. |

## Moduli

| Widget | Descrizione |
|---|---|
| [`NcTextField`](widgets/nc_text_field.md) | Campo di testo squadrato: fondo scuro, bordo che diventa primario al focus, testo d'aiuto o d'errore sotto. |
| [`NcSearchField`](widgets/nc_search_field.md) | Campo di ricerca: icona lente, pulsante per svuotare e, se passati, suggerimenti filtrati in una tendina sotto il campo. |
| [`NcSelect`](widgets/nc_select.md) | Menu a tendina squadrato. Include `NcSelectItem`. |
| [`NcOtpField`](widgets/nc_otp_field.md) | Caselle per un codice di conferma (OTP). |
| [`NcDateField`](widgets/nc_date_field.md) | Campo data: sembra un input, al tocco apre `showNcDatePicker`. Include `showNcDatePicker`, `ncFormatDate`. |
| [`NcCalendar`](widgets/nc_calendar.md) | Calendario mensile: settimana da lunedì, giorno scelto pieno primario, oggi bordato, giorni fuori intervallo attenuati e non selezionabili. Include `NcDateNames`. |
| [`NcCheckbox`](widgets/nc_checkbox.md) | Casella di spunta squadrata. |
| [`NcRadio`](widgets/nc_radio.md) | Scelta esclusiva. |
| [`NcSwitch`](widgets/nc_switch.md) | Interruttore squadrato: traccia primaria quando attivo. |
| [`NcSlider`](widgets/nc_slider.md) | Cursore squadrato: traccia piatta, riempimento primario, maniglia a rombo. |
| [`NcStepper`](widgets/nc_stepper.md) | Quantità con − e +: tre blocchi squadrati affiancati. |
| [`NcSegmented`](widgets/nc_segmented.md) | Scelta tra 2–4 opzioni: blocco pieno primario che scorre sotto l'opzione attiva. |
| [`NcRatingInput`](widgets/nc_rating_input.md) | Valutazione a stelle interattiva: anteprima al passaggio del mouse, frecce della tastiera, tocco sulla stella già scelta per azzerare. |
| [`NcTagInput`](widgets/nc_tag_input.md) | Campo per più etichette: Invio o virgola aggiungono, Backspace sul campo vuoto toglie l'ultima. |
| [`NcImageUpload`](widgets/nc_image_upload.md) | Caricamento immagini senza dipendenze: il widget mostra anteprime e stati, mentre la scelta del file la fa la tua app in `onAdd` (con image_picker, file_picker, la fotocamera…). |

## Form

| Widget | Descrizione |
|---|---|
| [`NcTextFormField`](widgets/nc_text_form_field.md) | `NcTextField` dentro un `Form`: validazione, `onSaved`, `reset`. Include `NcValidators`. |
| [`NcSelectFormField`](widgets/nc_select_form_field.md) | `NcSelect` dentro un `Form`. |
| [`NcDateFormField`](widgets/nc_date_form_field.md) | `NcDateField` dentro un `Form`. |
| [`NcCheckboxFormField`](widgets/nc_checkbox_form_field.md) | `NcCheckbox` dentro un `Form`. |

## Navigazione

| Widget | Descrizione |
|---|---|
| [`NcAppBar`](widgets/nc_app_bar.md) | Barra superiore: freccia indietro automatica, titolo (o marchio), azioni. |
| [`NcBottomNav`](widgets/nc_bottom_nav.md) | Barra di navigazione inferiore: pannello scuro, voce attiva con barra primaria in alto e testo condensato. Include `NcNavItem`. |
| [`NcSideNav`](widgets/nc_side_nav.md) | Navigazione laterale per tablet e desktop. Include `NcSideNavItem`. |
| [`NcTabs`](widgets/nc_tabs.md) | Schede orizzontali: testo condensato maiuscolo, linea primaria sotto la scheda attiva. |
| [`NcBreadcrumbs`](widgets/nc_breadcrumbs.md) | Percorso: i passi precedenti sono link, l'ultimo è la pagina corrente. Include `NcBreadcrumb`. |
| [`NcPagination`](widgets/nc_pagination.md) | Paginazione: frecce, numeri di pagina con "…" e pagina corrente piena. |
| [`NcPopoverMenu`](widgets/nc_popover_menu.md) | Menu contestuale che si apre sotto `anchor` al tocco. Include `NcMenuItem`. |

## Overlay e feedback

| Widget | Descrizione |
|---|---|
| [`NcDialog`](widgets/nc_dialog.md) | Finestra di dialogo: pannello con barra d'accento, titolo condensato, messaggio e azioni. Include `showNcDialog`, `showNcConfirm`. |
| [`showNcBottomSheet`](widgets/show_nc_bottom_sheet.md) | Pannello che sale dal basso, con maniglia e titolo opzionale. |
| [`NcNotification`](widgets/nc_notification.md) | Notifica in stile "smartphone in-game": icona app, mittente, messaggio. Include `NcToast`. |
| [`NcTooltip`](widgets/nc_tooltip.md) | Suggerimento al passaggio del mouse (o pressione lunga), nello stile del sistema: pannello scuro con bordo primario e testo chiaro. |
| [`NcAlert`](widgets/nc_alert.md) | Avviso dentro la pagina: barra colorata a sinistra, icona, titolo, messaggio, azione opzionale e pulsante di chiusura. |
| [`NcProgressBar`](widgets/nc_progress_bar.md) | Barra di avanzamento piatta. |
| [`NcSpinner`](widgets/nc_spinner.md) | Indicatore di caricamento: tre rombi che pulsano in sequenza. |
| [`NcSkeleton`](widgets/nc_skeleton.md) | Segnaposto di caricamento con un riflesso che scorre. Include `NcSkeletonTile`. |
| [`NcEmptyState`](widgets/nc_empty_state.md) | Stato vuoto: segno grafico, titolo condensato, spiegazione e azione. |

## Dati

| Widget | Descrizione |
|---|---|
| [`NcStatTile`](widgets/nc_stat_tile.md) | Riquadro statistica: etichetta, numero grande condensato, variazione. |
| [`NcTable`](widgets/nc_table.md) | Tabella semplice: intestazione condensata, righe con divisori e hover. Include `NcTableColumn`. |
| [`NcLeaderboard`](widgets/nc_leaderboard.md) | Contenitore per una lista di `NcLeaderboardRow` con divisori. Include `NcLeaderboardRow`. |
| [`NcTimeline`](widgets/nc_timeline.md) | Sequenza verticale di passi collegati da una linea. Include `NcTimelineStep`. |
| [`NcChecklist`](widgets/nc_checklist.md) | Elenco di obiettivi con avanzamento. Include `NcChecklistItem`. |
| [`NcCarousel`](widgets/nc_carousel.md) | Scorre tra più pannelli: frecce ai lati, indicatore a rombi sotto, riproduzione automatica opzionale (in pausa con il mouse sopra). |

## HUD

| Widget | Descrizione |
|---|---|
| [`NcStatBar`](widgets/nc_stat_bar.md) | Barra a segmenti stile HUD (salute, armatura, stamina, progresso...). |
| [`NcHeatLevel`](widgets/nc_heat_level.md) | Indicatore a stelle del "livello di allerta" (0..max). |
| [`NcMoneyCounter`](widgets/nc_money_counter.md) | Contatore di denaro animato che "scorre" verso il nuovo valore. |

---
_Rigenerare con `dart run tool/docgen/bin/docgen.dart` dalla cartella del package._
