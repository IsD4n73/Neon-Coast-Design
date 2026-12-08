# Neon Coast UI

[English version](README.en.md)

Design system e libreria di widget per Flutter: interfacce piatte e squadrate blu notte,
accento rosa, rombo dorato, titoli condensati maiuscoli. Il tramonto tropicale resta per illustrazioni e dettagli.

> Ispirato al mood visivo dei moderni open-world ambientati in Florida. Nessun asset, logo,
> font o marchio di terze parti è incluso: tutto è disegnato in codice.

**Documentazione di ogni widget:** [doc/README.md](doc/README.md) (una pagina per widget con esempio, parametri, comportamento e testi usati), anche [in inglese](doc/en/README.md).

## Installazione

```yaml
dependencies:
  neon_coast_ui:
    path: ../neon_coast_ui   # oppure git: ...
```

```dart
import 'package:neon_coast_ui/neon_coast_ui.dart';

MaterialApp(
  theme: NcThemeData.dark(
    // facoltativo, con il package google_fonts:
    displayFont: (s) => GoogleFonts.barlowCondensed(textStyle: s),
    bodyFont: (s) => GoogleFonts.figtree(textStyle: s),
    // oppure font registrati in pubspec: displayFamily: 'Barlow Condensed'
  ),
  home: ...,
);
```

## Token

| Gruppo | Classe | Contenuto |
|---|---|---|
| Colori | `NcColors` | superfici night / dusk / panel / line, accenti rose / gold, testo text / textMuted / textFaint, tramonto e oceano per illustrazioni |
| Gradienti | `NcGradients` | sunset, ocean, nightDrive, sky, money, glass |
| Spaziatura | `NcSpacing` | griglia da 4: xxs 2 → xxxl 48 |
| Raggi | `NcRadii` | sm 2, md 4, lg 8, pill |
| Ombre | `NcShadows` | `glow(color)`, soft |
| Movimento | `NcMotion` | fast/normal/slow, curve snappy/smooth |
| Tipografia | `NcTypography` | hero, display, title, subtitle, body, label, caption, numeric |

Dal `BuildContext`: `context.nc.typography.display`, `context.nc.primary`, `context.nc.primaryGradient`…
Personalizza con `NcThemeData.dark(override: NcTheme(...).copyWith(...))` — ad es. `glowIntensity: 1` per riaccendere gli aloni neon (spenti di default).

## Widget

| Widget | Descrizione |
|---|---|
| `NcButton` | Varianti primary / secondary / outline / ghost / danger / gradient, 3 taglie, loading, icona o `leading` libero |
| `NcCard` | Pannello piatto; `accentTop` (barra colorata in alto), `gradientBorder`, `blur` per l'effetto vetro |
| `NcBrandMark`, `NcDiamond` | Rombo dorato + etichetta: marchio e kicker |
| `NcTextToggle` | Selettore testuale "Telefono / Email" |
| `NcLink`, `NcRichText` | Link testuali e paragrafi con link sottolineati |
| `NcDividerText` | Divisore con etichetta centrale ("OPPURE") |
| `NcOtpField` | Caselle per codice di conferma: solo cifre, incolla, `onCompleted` |
| `NcDialog`, `showNcDialog`, `showNcConfirm` | Finestre di dialogo con barra d'accento; conferma sì/no anche distruttiva |
| `showNcBottomSheet` | Pannello dal basso con maniglia e titolo |
| `NcTabs` | Schede condensate con linea primaria sotto l'attiva |
| `NcCheckbox`, `NcRadio` | Spunta squadrata, scelta esclusiva a rombo, con etichetta e descrizione |
| `NcAppBar`, `NcIconButton` | Barra superiore con indietro automatico e azioni; bottone icona con badge a rombo |
| `NcSelect`, `NcSelectItem` | Menu a tendina squadrato con icone e descrizioni, voce scelta con barra rosa; Esc chiude |
| `NcSearchField` | Ricerca con pulsante per svuotare e suggerimenti filtrati |
| `NcAlert` | Avviso info / successo / attenzione / errore con barra a sinistra, azione e chiusura |
| `NcProgressBar`, `NcSpinner` | Avanzamento piatto (anche indeterminato); tre rombi che pulsano |
| `NcSkeleton`, `NcSkeletonTile` | Segnaposto di caricamento con riflesso che scorre |
| `NcEmptyState` | Stato vuoto con rombo o icona, titolo, testo e azione |
| `NcSlider` | Traccia squadrata con maniglia a rombo, scatti opzionali, tastiera |
| `NcStepper` | Quantità con − e +, con limiti |
| `NcSegmented` | Scelta tra 2–4 opzioni con blocco pieno che scorre |
| `NcCalendar`, `NcDateField`, `showNcDatePicker` | Calendario (settimana da lunedì, nomi italiani sostituibili), campo data e finestra di scelta |
| `NcStatTile` | Numero grande con etichetta e variazione ▲/▼ |
| `NcAccordion` | Sezioni che si aprono e si chiudono, barra rosa su quella aperta |
| `NcTable`, `NcLeaderboard`, `NcLeaderboardRow` | Tabella con intestazione e hover; classifica con podio, "TU" evidenziato e tendenza |
| `NcMediaCard` | Immagine (o qualsiasi sfondo) con testo sovrapposto, badge e prezzo |
| `NcTimeline` | Passi collegati con rombi: fatto, in corso (pulsa), da fare, fallito |
| `NcChecklist` | Obiettivi con avanzamento; i facoltativi non contano nel totale |
| `NcTooltip`, `NcPopoverMenu` | Suggerimento con bordo rosa; menu contestuale con barra rosa e voci distruttive in rosso |
| `NcTextFormField`, `NcSelectFormField`, `NcDateFormField`, `NcCheckboxFormField` | Versioni per `Form`: `isRequired`, `validator`, `onSaved`, `reset` |
| `NcSideNav` | Navigazione laterale espansa/ridotta, sezioni, badge, header e footer |
| `NcPagination` | Frecce, numeri con "…", modalità compatta "Pagina X di Y" |
| `NcBreadcrumbs` | Percorso con link e pagina corrente |
| `NcCarousel` | Pannelli scorrevoli, frecce, rombi, autoplay, anteprima dei vicini |
| `NcRatingInput` | Stelle interattive con anteprima, tastiera, sola lettura |
| `NcImageUpload` | Area di caricamento, anteprime, avanzamento, limite; la scelta del file la fa l'app |
| `NcTagInput` | Tag con Invio/virgola/Backspace, suggerimenti, limite |
| `NcGradientText`, `NcSectionTitle` | Testo riempito di gradiente, titoli di sezione con kicker a rombo |
| `NcBadge`, `NcChip` | Etichette e chip filtro |
| `NcTextField` | Input squadrato, bordo primario al focus, testo d'aiuto o errore |
| `NcStatBar` | Barra HUD a segmenti inclinati (salute, armatura, progresso) |
| `NcHeatLevel` | Livello di allerta a stelle pulsanti |
| `NcMoneyCounter` | Contatore di denaro animato con separatori |
| `NcNotification`, `NcToast.show()` | Notifica stile smartphone, anche come toast animato dall'alto |
| `NcSwitch`, `NcListTile` | Interruttore squadrato, riga impostazioni |
| `NcAvatar` | Avatar quadrato o tondo con pallino online |
| `NcBottomNav` | Barra di navigazione con indicatore primario in alto |
| `NcSunsetBackground` | Illustrazione procedurale: tramonto, sole a strisce, oceano, palme |

## Testi dall'esterno

Tutti i testi che i widget mostrano da soli (tooltip, "Conferma", nomi dei mesi, "Campo obbligatorio"…) stanno in `NcStrings`. Ogni campo ha un default italiano; c'è anche `NcStrings.english`.

```dart
// Per tutta l'app
theme: NcThemeData.dark(strings: NcStrings.english),

// Solo alcuni testi, dalle tue traduzioni o da un server
theme: NcThemeData.dark(strings: NcStrings.italian.copyWith(close: tr('close'), requiredField: tr('required'))),

// Cambio a runtime (es. selettore lingua): ricostruisci lo scope e i widget si aggiornano
MaterialApp(builder: (context, child) => NcStringsScope(strings: currentStrings, child: child!), ...)
```

I parametri dei singoli widget (`hint`, `confirmLabel`, `app`…) hanno sempre la precedenza.

## Form

```dart
Form(
  key: formKey,
  child: Column(children: [
    NcTextFormField(label: 'Email', isRequired: true, validator: NcValidators.email(tr('invalid_email')), onSaved: ...),
    NcSelectFormField<String>(label: 'Piattaforma', isRequired: true, items: [...], onSaved: ...),
    NcDateFormField(label: 'Nascita', isRequired: true, onSaved: ...),
    NcCheckboxFormField(label: 'Accetto i termini', isRequired: true),
  ]),
);
```

Il messaggio di `isRequired` viene da `NcStrings.requiredField`, quindi segue la lingua corrente. Gli altri messaggi li passi tu ai validatori (`NcValidators.email`, `minLength`, `pattern`, `compose`).

## Gallery

```powershell
cd example; flutter run -d chrome
```

> Su Windows, se il progetto si trova in un percorso molto lungo, `flutter build`/`flutter test`
> possono fallire per il limite di 260 caratteri: spostalo in un percorso più corto.

## Rigenerare la documentazione

Le tabelle dei parametri in `doc/` sono lette dal codice; esempi e note stanno in `doc_src/widgets.md` (italiano) e `doc_src/widgets.en.md` (inglese), le traduzioni inglesi delle descrizioni del codice in `doc_src/api.en.md`. Dopo aver cambiato un widget:

```powershell
cd tool/docgen; dart pub get; cd ../..
dart run tool/docgen/bin/docgen.dart --check     # segnala descrizioni, pagine e traduzioni mancanti
dart run tool/docgen/bin/docgen.dart --dump-en   # testi italiani da tradurre, nel formato di api.en.md
dart run tool/docgen/bin/docgen.dart             # riscrive doc/ e doc/en/
```

## Licenza

[MIT](LICENSE).
