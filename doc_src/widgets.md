# Sorgente della documentazione dei widget

Ogni sezione `## Nome | Categoria | Extra1, Extra2` diventa la pagina
`doc/widgets/nome.md`. Il testo sotto l'intestazione (esempi, note) viene
copiato così com'è; descrizione della classe e tabelle dei parametri sono
lette dal codice. Rigenera con `dart run tool/docgen/bin/docgen.dart`.

## NcThemeData | Sistema |

### Quando usarlo
Sempre: è il punto di partenza. Crea il `ThemeData` Material 3 con colori, tipografia e l'estensione `NcTheme`, da cui tutti i widget leggono i token.

### Esempio
```dart
MaterialApp(
  theme: NcThemeData.dark(
    displayFont: (s) => GoogleFonts.barlowCondensed(textStyle: s),
    bodyFont: (s) => GoogleFonts.figtree(textStyle: s),
    strings: NcStrings.italian,
  ),
  home: const HomePage(),
);
```

### Note
- Senza font esterni la libreria usa il font di sistema: per l'aspetto condensato passa `displayFont`/`displayFamily`.
- Dentro i widget leggi i token con `context.nc` (es. `context.nc.primary`, `context.nc.typography.title`).
- `override` sostituisce l'intera `NcTheme`: utile per cambiare colori (`NcTheme(typography: …, primary: …)`) o riaccendere il glow (`glowIntensity: 1`).

## NcStringsScope | Sistema | NcStrings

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

## NcShadows | Sistema |

### Quando usarlo
Per ombre coerenti con il sistema nei tuoi widget: `NcShadows.soft` per i pannelli, `NcShadows.lift` per hover, `NcShadows.glow(colore)` per l'alone neon (spento se `intensity` ≤ 0).

### Esempio
```dart
Container(
  decoration: BoxDecoration(
    boxShadow: NcShadows.glow(context.nc.primary, intensity: context.nc.glowIntensity),
  ),
);
```

## NcSectionTitle | Testo e marchio |

### Quando usarlo
Per aprire una sezione di pagina: kicker con il rombo, titolo condensato maiuscolo, sottotitolo opzionale e un widget a destra.

### Esempio
```dart
NcSectionTitle(
  kicker: 'Garage',
  title: 'I tuoi veicoli',
  subtitle: '4 posti liberi',
  trailing: NcButton(label: 'Aggiungi', size: NcButtonSize.small, onPressed: () {}),
)
```

## NcGradientText | Testo e marchio |

### Quando usarlo
Per un titolo o una parola da far risaltare con il gradiente tramonto. Usalo con parsimonia: una volta per schermata.

### Esempio
```dart
NcGradientText('TRAMONTO', style: context.nc.typography.display)
```

## NcBrandMark | Testo e marchio | NcDiamond

### Quando usarlo
Per il marchio dell'app o come kicker sopra un titolo: rombo dorato + etichetta maiuscola nel colore primario.

### Esempio
```dart
const NcBrandMark(label: 'Coast Missions')
const NcBrandMark(label: 'Novità', size: 12, color: NcColors.oceanTeal)
const NcDiamond(size: 10) // solo il rombo
```

## NcDividerText | Testo e marchio |

### Quando usarlo
Tra due alternative, ad esempio login con email e login social.

### Esempio
```dart
const NcDividerText('oppure')
```

## NcRichText | Testo e marchio | NcSpan

### Quando usarlo
Per un paragrafo piccolo con link in linea (termini, privacy, "scopri di più").

### Esempio
```dart
NcRichText([
  const NcSpan('Continuando accetti i nostri '),
  NcSpan.link('Termini', () => openTerms()),
  const NcSpan(' e la '),
  NcSpan.link('Privacy Policy', () => openPrivacy()),
  const NcSpan('.'),
])
```

### Note
- I link sono sottolineati, hanno il cursore a mano e sono annunciati come link agli screen reader.

## NcLink | Testo e marchio |

### Quando usarlo
Per un'azione secondaria testuale isolata ("Torna alle app", "Reinvia codice").

### Esempio
```dart
NcLink('Torna alle app', onTap: () => Navigator.pop(context))
```

## NcTextToggle | Testo e marchio |

### Quando usarlo
Per scegliere tra 2–3 modalità in modo discreto sopra un campo ("Telefono / Email"). Se la scelta è più importante usa `NcSegmented`.

### Esempio
```dart
NcTextToggle(
  options: const ['Telefono', 'Email'],
  selected: mode,
  onChanged: (i) => setState(() => mode = i),
)
```

## NcButton | Bottoni e azioni |

### Quando usarlo
Per ogni azione. Una sola `primary` per schermata; `secondary` per le alternative (es. login social), `outline`/`ghost` per azioni minori, `danger` per azioni distruttive, `gradient` solo per momenti speciali.

### Esempio
```dart
NcButton(label: 'Accetta', icon: Icons.flag_outlined, onPressed: accept)
NcButton(label: 'Google', variant: NcButtonVariant.secondary, expand: true, leading: googleLogo, onPressed: signIn)
NcButton(label: 'Invio', loading: true, onPressed: send)
const NcButton(label: 'Disattivo', onPressed: null)
```

### Valori
- `NcButtonVariant`: `primary`, `secondary`, `outline`, `ghost`, `danger`, `gradient`.
- `NcButtonSize`: `small` (34 px), `medium` (46 px), `large` (54 px).

### Comportamento
- Hover: si schiarisce; pressione: si scurisce e si riduce leggermente.
- Con `onPressed: null` è semitrasparente con cursore "vietato"; con `loading` mostra lo spinner e non risponde.
- L'etichetta è sempre maiuscola e si tronca con "…" se lo spazio non basta.

## NcIconButton | Bottoni e azioni |

### Quando usarlo
Per azioni con sola icona in barre e toolbar. Metti sempre un `tooltip`: è anche il nome letto dagli screen reader.

### Esempio
```dart
NcIconButton(icon: Icons.search_rounded, tooltip: 'Cerca', onPressed: openSearch)
NcIconButton(icon: Icons.notifications_none_rounded, tooltip: 'Notifiche', badge: true, onPressed: openInbox)
```

## NcChip | Bottoni e azioni |

### Quando usarlo
Per filtri e categorie selezionabili.

### Esempio
```dart
Wrap(spacing: 8, children: [
  for (final c in ['Tutti', 'Auto', 'Moto'])
    NcChip(label: c, selected: filter == c, onTap: () => setState(() => filter = c)),
])
```

## NcBadge | Bottoni e azioni |

### Quando usarlo
Per etichette brevi e non interattive: stato, novità, prezzo.

### Esempio
```dart
const NcBadge(label: 'Nuovo', solid: true)
const NcBadge(label: 'Vendita', color: NcColors.oceanTeal, icon: Icons.sell_outlined)
```

## NcCard | Contenitori e contenuti |

### Quando usarlo
Come pannello base per raggruppare contenuti. `accentTop` per dare importanza (form, dialoghi, elementi in evidenza); `blur` solo sopra illustrazioni o immagini.

### Esempio
```dart
NcCard(
  accentTop: true,
  child: Column(children: [...]),
)
NcCard(onTap: openDetail, child: ...) // card cliccabile
```

## NcMediaCard | Contenitori e contenuti |

### Quando usarlo
Per elementi visivi (veicoli, proprietà, luoghi) con immagine a tutta superficie e testo sovrapposto.

### Esempio
```dart
NcMediaCard(
  kicker: 'Proprietà',
  title: 'Villa sul lungomare',
  subtitle: '3 camere · piscina',
  image: const AssetImage('assets/villa.jpg'),
  badges: const [NcBadge(label: 'Nuovo', solid: true)],
  trailing: Text(r'$2.45M'),
  onTap: openVilla,
)
```

### Note
- Al posto di `image` puoi passare `background`: qualsiasi widget (gradiente, `NcSunsetBackground`, video…).
- Un velo scuro in basso garantisce la leggibilità del testo.

## NcListTile | Contenitori e contenuti |

### Quando usarlo
Per righe di elenchi e impostazioni: icona in un quadrato colorato, titolo, sottotitolo e un controllo a destra.

### Esempio
```dart
NcListTile(
  icon: Icons.notifications_none_rounded,
  title: 'Notifiche',
  subtitle: 'Messaggi e chiamate',
  trailing: NcSwitch(value: on, onChanged: (v) => setState(() => on = v)),
)
```

## NcAvatar | Contenitori e contenuti |

### Quando usarlo
Per persone e contatti. Quadrato di default, coerente con lo stile; tondo con `shape: NcAvatarShape.circle`.

### Esempio
```dart
const NcAvatar(initials: 'RK', online: true)
NcAvatar(image: NetworkImage(url), size: 56, shape: NcAvatarShape.circle)
```

## NcAccordion | Contenitori e contenuti | NcAccordionItem

### Quando usarlo
Per FAQ e dettagli opzionali: mostra solo i titoli e apre il contenuto a richiesta.

### Esempio
```dart
NcAccordion(
  initiallyOpen: const {0},
  items: const [
    NcAccordionItem(title: 'Come guadagno soldi?', body: 'Completa missioni…', icon: Icons.help_outline),
    NcAccordionItem(title: 'Dettagli', child: MyDetails()),
  ],
)
```

### Comportamento
- Una sezione aperta alla volta; con `allowMultiple: true` più sezioni.
- La sezione aperta ha la barra rosa a sinistra; l'icona + ruota in ×. Lo stato "espanso" è annunciato agli screen reader.

## NcSunsetBackground | Contenitori e contenuti |

### Quando usarlo
Come sfondo di copertine, intestazioni o schermate di caricamento. È disegnato in codice: nessun asset.

### Esempio
```dart
SizedBox(
  height: 400,
  child: NcSunsetBackground(
    dim: 0.2,
    child: SafeArea(child: MyHeroContent()),
  ),
)
```

## NcTextField | Moduli |

### Quando usarlo
Per l'inserimento di testo libero. Dentro un `Form` usa `NcTextFormField`.

### Esempio
```dart
NcTextField(
  label: 'Nome in codice',
  hint: 'Es. Sunset Rider',
  icon: Icons.badge_outlined,
  helperText: 'Visibile agli altri giocatori.',
  onChanged: (v) => name = v,
)
```

### Comportamento
- Bordo rosa da 2 px al focus, rosso con `errorText` (che sostituisce `helperText`).

## NcSearchField | Moduli |

### Quando usarlo
Per cercare in un elenco. Con `suggestions` propone le voci che contengono il testo digitato.

### Esempio
```dart
NcSearchField(
  hint: 'Cerca un contatto…',
  suggestions: contacts,
  onChanged: (q) => setState(() => query = q),
  onSuggestionSelected: openContact,
)
```

### Testi
`NcStrings.searchHint` (segnaposto di default), `NcStrings.clear` (tooltip della X).

## NcSelect | Moduli | NcSelectItem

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

## NcOtpField | Moduli |

### Quando usarlo
Per codici di conferma (SMS, email, 2FA).

### Esempio
```dart
NcOtpField(
  autofocus: true,
  errorText: wrong ? 'Codice non valido.' : null,
  onCompleted: (code) => verify(code),
)
```

### Comportamento
- Un solo campo invisibile riceve l'input: funzionano incolla, cancella, tastiera numerica e il riempimento automatico dei codici SMS (`AutofillHints.oneTimeCode`).
- Accetta solo cifre. Le caselle si restringono se lo spazio non basta.

## NcDateField | Moduli | showNcDatePicker, ncFormatDate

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

## NcCalendar | Moduli | NcDateNames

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

## NcCheckbox | Moduli |

### Quando usarlo
Per opzioni indipendenti attivabili. Dentro un `Form` usa `NcCheckboxFormField`.

### Esempio
```dart
NcCheckbox(
  value: newsletter,
  label: 'Newsletter',
  description: 'Una mail a settimana.',
  onChanged: (v) => setState(() => newsletter = v),
)
```

### Comportamento
- Si tocca tutta la riga (casella + etichetta). `onChanged: null` la disattiva.

## NcRadio | Moduli |

### Quando usarlo
Per una scelta esclusiva tra poche opzioni, tutte visibili. Il segno è un rombo, coerente con il marchio.

### Esempio
```dart
for (final d in ['facile', 'normale', 'difficile'])
  NcRadio<String>(
    value: d,
    groupValue: difficulty,
    label: d,
    onChanged: (v) => setState(() => difficulty = v),
  )
```

## NcSwitch | Moduli |

### Quando usarlo
Per impostazioni on/off che hanno effetto immediato.

### Esempio
```dart
NcSwitch(value: radio, onChanged: (v) => setState(() => radio = v))
```

## NcSlider | Moduli |

### Quando usarlo
Per valori in un intervallo dove conta più la posizione che il numero esatto (volume, sensibilità).

### Esempio
```dart
NcSlider(
  label: 'Volume',
  value: volume,
  divisions: 10,
  onChanged: (v) => setState(() => volume = v),
)
NcSlider(
  label: 'Sensibilità',
  value: sens, min: 1, max: 10,
  valueLabel: (v) => v.toStringAsFixed(1),
  onChanged: (v) => setState(() => sens = v),
)
```

### Comportamento
- Si trascina, si tocca sulla traccia e si regola con le frecce (dopo il tocco ha il focus).
- Per gli screen reader è uno slider con "aumenta/diminuisci".

## NcStepper | Moduli |

### Quando usarlo
Per piccole quantità intere (1–99).

### Esempio
```dart
NcStepper(label: 'Caricatori', value: qty, min: 0, max: 10, onChanged: (v) => setState(() => qty = v))
```

### Testi
`NcStrings.increase`, `decrease` (tooltip dei bottoni).

## NcSegmented | Moduli |

### Quando usarlo
Per scegliere tra 2–4 opzioni sempre visibili (periodo, vista).

### Esempio
```dart
NcSegmented<String>(
  value: period,
  onChanged: (v) => setState(() => period = v),
  segments: const [('day', 'Giorno'), ('week', 'Settimana'), ('month', 'Mese')],
)
```

### Note
- Senza `expand` ogni segmento è largo `segmentWidth`; con `expand` si dividono la larghezza.

## NcRatingInput | Moduli |

### Quando usarlo
Per chiedere una valutazione, o per mostrarla in sola lettura (`onChanged: null`).

### Esempio
```dart
NcRatingInput(value: rating, onChanged: (v) => setState(() => rating = v))
const NcRatingInput(value: 3, onChanged: null, size: 18)
```

### Comportamento
- Anteprima al passaggio del mouse; toccare la stella già scelta azzera (disattivabile con `allowClear: false`); frecce della tastiera.

### Testi
`NcStrings.rating(value, max)` per gli screen reader.

## NcTagInput | Moduli |

### Quando usarlo
Per più valori liberi (tag, parole chiave, destinatari).

### Esempio
```dart
NcTagInput(
  label: 'Tag',
  tags: tags,
  maxTags: 6,
  suggestions: const ['Furtivo', 'Notturno'],
  onChanged: (t) => setState(() => tags = t),
)
```

### Comportamento
- Invio o virgola aggiungono; Backspace sul campo vuoto toglie l'ultimo; doppioni (anche con maiuscole diverse) ignorati.
- Raggiunto `maxTags` il campo di testo sparisce e compare il messaggio del limite.

### Testi
`NcStrings.addTagHint`, `remove(tag)`, `maxItems(max)`.

## NcImageUpload | Moduli |

### Quando usarlo
Per caricare una o più immagini. La libreria non sceglie i file: lo fa la tua app in `onAdd` (con `image_picker`, `file_picker`, la fotocamera…), così non ci sono dipendenze.

### Esempio
```dart
NcImageUpload(
  label: 'Foto del veicolo',
  images: images,
  maxImages: 4,
  uploadProgress: progress, // null quando non sta caricando
  onAdd: () async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (file != null) upload(file);
  },
  onRemove: (i) => setState(() => images.removeAt(i)),
)
```

### Testi
`NcStrings.addImage`, `addImageHint`, `uploading`, `remove`, `maxItems`.

## NcTextFormField | Form | NcValidators

### Quando usarlo
Come `NcTextField`, ma dentro un `Form`: validazione, `onSaved` e `reset`.

### Esempio
```dart
final formKey = GlobalKey<FormState>();

Form(
  key: formKey,
  child: Column(children: [
    NcTextFormField(
      label: 'Email',
      isRequired: true,
      validator: NcValidators.compose([
        NcValidators.email(tr('invalid_email')),
      ]),
      onSaved: (v) => data.email = v,
    ),
    NcButton(label: 'Salva', onPressed: () {
      if (formKey.currentState!.validate()) formKey.currentState!.save();
    }),
  ]),
);
```

### Note
- Il messaggio di `isRequired` è `NcStrings.requiredField` e segue la lingua corrente anche dopo che l'errore è comparso.
- `validator` riceve il valore solo se il campo non è vuoto oppure se non è obbligatorio.

## NcSelectFormField | Form |

### Esempio
```dart
NcSelectFormField<String>(
  label: 'Piattaforma',
  isRequired: true,
  items: const [NcSelectItem(value: 'pc', label: 'PC')],
  onSaved: (v) => data.platform = v,
)
```

## NcDateFormField | Form |

### Esempio
```dart
NcDateFormField(
  label: 'Data di nascita',
  isRequired: true,
  lastDate: DateTime.now(),
  validator: (d) => d != null && isAdult(d) ? null : tr('must_be_adult'),
  onSaved: (d) => data.birth = d,
)
```

## NcCheckboxFormField | Form |

### Quando usarlo
Per caselle che vanno validate, tipicamente l'accettazione dei termini (`isRequired: true` = deve essere spuntata).

### Esempio
```dart
NcCheckboxFormField(label: 'Accetto i termini di servizio', isRequired: true)
```

## NcAppBar | Navigazione |

### Quando usarlo
Come barra superiore delle pagine interne. In cima alle pagine principali puoi usare un `NcBrandMark` come `titleWidget`.

### Esempio
```dart
Scaffold(
  appBar: NcAppBar(
    title: 'Garage',
    actions: [NcIconButton(icon: Icons.search_rounded, tooltip: 'Cerca', onPressed: openSearch)],
  ),
)
```

### Comportamento
- Se la pagina può tornare indietro mostra da sola la freccia (tooltip `NcStrings.back`).

## NcBottomNav | Navigazione | NcNavItem

### Quando usarlo
Navigazione principale su telefono, 3–5 voci. Su tablet e desktop usa `NcSideNav`.

### Esempio
```dart
Scaffold(
  bottomNavigationBar: NcBottomNav(
    currentIndex: tab,
    onTap: (i) => setState(() => tab = i),
    items: const [
      NcNavItem(icon: Icons.map_outlined, label: 'Mappa'),
      NcNavItem(icon: Icons.person_outline, label: 'Profilo'),
    ],
  ),
)
```

## NcSideNav | Navigazione | NcSideNavItem

### Quando usarlo
Navigazione principale su tablet e desktop. Riducila a sole icone quando lo spazio è poco.

### Esempio
```dart
Row(children: [
  NcSideNav(
    expanded: expanded,
    onToggleExpanded: () => setState(() => expanded = !expanded),
    selectedIndex: index,
    onSelected: (i) => setState(() => index = i),
    header: const NcBrandMark(label: 'Coast'),
    items: const [
      NcSideNavItem(icon: Icons.map_outlined, label: 'Mappa', section: 'Gioco'),
      NcSideNavItem(icon: Icons.flag_outlined, label: 'Missioni', badge: '3'),
    ],
  ),
  Expanded(child: content),
])
```

### Comportamento
- Ridotta: le etichette compaiono nei tooltip, le sezioni diventano linee, i badge un rombo dorato.

### Testi
`NcStrings.expandMenu`, `collapseMenu`.

## NcTabs | Navigazione |

### Quando usarlo
Per passare tra viste dello stesso contenuto (Auto / Moto / Barche).

### Esempio
```dart
NcTabs(
  tabs: const ['Auto', 'Moto', 'Barche'],
  selected: tab,
  expand: true,
  onChanged: (i) => setState(() => tab = i),
)
```

### Note
- Senza `expand` le schede hanno la loro larghezza e, se non stanno, scorrono orizzontalmente.

## NcBreadcrumbs | Navigazione | NcBreadcrumb

### Quando usarlo
Nelle pagine profonde su desktop, per mostrare dove ci si trova e tornare indietro di più livelli.

### Esempio
```dart
NcBreadcrumbs(items: [
  NcBreadcrumb('Home', icon: Icons.home_outlined, onTap: goHome),
  NcBreadcrumb('Garage', onTap: goGarage),
  const NcBreadcrumb('Coupé Sunset GT'),
])
```

### Testi
`NcStrings.breadcrumbs` (nome della regione per gli screen reader).

## NcPagination | Navigazione |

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

## NcPopoverMenu | Navigazione | NcMenuItem

### Quando usarlo
Per azioni secondarie su un elemento (menu "⋮").

### Esempio
```dart
NcPopoverMenu(
  anchor: NcIconButton(icon: Icons.more_vert_rounded, tooltip: 'Altro', onPressed: () {}),
  items: [
    NcMenuItem(label: 'Condividi', icon: Icons.share_outlined, onTap: share),
    NcMenuItem(label: 'Blocca', icon: Icons.block_rounded, destructive: true, onTap: block),
  ],
)
```

### Comportamento
- Si apre sotto l'ancora (allineato a destra di default), con la barra rosa in alto; si chiude scegliendo, toccando fuori o con Esc.

## NcDialog | Overlay e feedback | showNcDialog, showNcConfirm

### Quando usarlo
Per conferme e scelte che bloccano il flusso. Per messaggi che non richiedono risposta usa `NcToast` o `NcAlert`.

### Esempio
```dart
final ok = await showNcConfirm(
  context,
  title: 'Vendere la villa?',
  message: 'L\'azione non si può annullare.',
  confirmLabel: 'Vendi',
  destructive: true,
);

showNcDialog(context, builder: (ctx) => NcDialog(
  title: 'Dettagli',
  content: MyContent(),
  actions: [NcButton(label: 'Chiudi', expand: true, onPressed: () => Navigator.pop(ctx))],
));
```

### Testi
`NcStrings.confirm`, `cancel`, `close` (etichetta dello sfondo per gli screen reader).

## showNcBottomSheet | Overlay e feedback |

Apre un pannello che sale dal basso, con maniglia, barra rosa in alto e titolo opzionale.

### Quando usarlo
Per scelte e azioni legate al contesto su telefono (filtri, opzioni, selezione da elenco).

### Esempio
```dart
showNcBottomSheet<void>(
  context,
  title: 'Scegli la radio',
  builder: (ctx) => MyRadioList(),
);
```

## NcNotification | Overlay e feedback | NcToast

### Quando usarlo
Per notifiche in stile smartphone: fisse in una lista (`NcNotification`) o temporanee che scendono dall'alto (`NcToast.show`).

### Esempio
```dart
NcToast.show(
  context,
  title: 'Nuova missione',
  message: 'Raggiungi il molo prima del tramonto.',
  icon: Icons.flag_outlined,
);
```

### Testi
`NcStrings.notificationApp`, `notificationNow` (default di `app` e `time`).

## NcTooltip | Overlay e feedback |

### Quando usarlo
Per spiegare icone e controlli senza testo. `NcIconButton` ha già un `tooltip` suo.

### Esempio
```dart
NcTooltip(message: 'Chiama', child: Icon(Icons.call_outlined))
```

## NcAlert | Overlay e feedback |

### Quando usarlo
Per messaggi dentro la pagina che devono restare visibili (aggiornamenti, errori di connessione, avvisi).

### Esempio
```dart
NcAlert(
  type: NcAlertType.danger,
  title: 'Connessione persa',
  message: 'Impossibile raggiungere il server.',
  actionLabel: 'Riprova',
  onAction: retry,
  onClose: () => setState(() => hidden = true),
)
```

### Valori
`NcAlertType`: `info` (turchese), `success` (verde), `warning` (oro), `danger` (rosso).

### Testi
`NcStrings.close` (tooltip della X).

## NcProgressBar | Overlay e feedback |

### Quando usarlo
Per avanzamenti misurabili (`value` 0..1) o attese di durata ignota (`value: null`).

### Esempio
```dart
NcProgressBar(label: 'Download', value: 0.42)
const NcProgressBar(label: 'Connessione al server') // indeterminata
```

## NcSpinner | Overlay e feedback |

### Quando usarlo
Per attese brevi senza avanzamento, accanto a un testo ("Caricamento…").

### Esempio
```dart
const NcSpinner()
```

### Testi
`NcStrings.loading` per gli screen reader.

## NcSkeleton | Overlay e feedback | NcSkeletonTile

### Quando usarlo
Al posto dei contenuti mentre caricano, con la stessa forma: l'utente capisce cosa sta arrivando.

### Esempio
```dart
if (loading)
  for (var i = 0; i < 3; i++) const NcSkeletonTile()
else
  ...items.map(MyTile.new),

const NcSkeleton(width: 120, height: 14)
const NcSkeleton.line()
const NcSkeleton.square(size: 44)
```

## NcEmptyState | Overlay e feedback |

### Quando usarlo
Per liste e pagine vuote: spiega perché è vuoto e cosa fare.

### Esempio
```dart
NcEmptyState(
  title: 'Garage vuoto',
  message: 'Completa una missione per ottenere un veicolo.',
  actionLabel: 'Trova veicoli',
  onAction: openShop,
)
```

## NcStatTile | Dati |

### Quando usarlo
Per numeri chiave in dashboard e profili.

### Esempio
```dart
const NcStatTile(label: 'Patrimonio', value: r'$2.6M', delta: 12, caption: 'questa settimana')
const NcStatTile(label: 'Allerta media', value: '1.8', delta: -20, invertDelta: true)
```

### Note
- `delta` positivo ▲ verde, negativo ▼ rosso; con `invertDelta` i colori si invertono (per metriche dove scendere è bene).
- Il valore si riduce per stare nello spazio invece di andare a capo.

## NcTable | Dati | NcTableColumn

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

## NcLeaderboard | Dati | NcLeaderboardRow

### Quando usarlo
Per classifiche.

### Esempio
```dart
NcLeaderboard(
  title: 'Classifica settimanale',
  rows: const [
    NcLeaderboardRow(rank: 1, name: 'Marisol', score: r'$3.2M', trend: 1),
    NcLeaderboardRow(rank: 4, name: 'Tu', score: r'$2.6M', isMe: true),
  ],
)
```

### Note
- Primi tre: posizione oro, argento, bronzo; il primo ha il rombo. La riga `isMe` è evidenziata con la barra rosa e l'etichetta `NcStrings.you`.

## NcTimeline | Dati | NcTimelineStep

### Quando usarlo
Per sequenze di passi con stato (missioni, ordini, onboarding).

### Esempio
```dart
const NcTimeline(steps: [
  NcTimelineStep(title: 'Incontra Ricky', time: '21:40', status: NcStepStatus.done),
  NcTimelineStep(title: 'Raggiungi il molo', status: NcStepStatus.active),
  NcTimelineStep(title: 'Fuga'),
])
```

### Valori
`NcStepStatus`: `done`, `active` (il rombo pulsa), `pending`, `failed`.

### Testi
`NcStrings.stepDone`, `stepActive`, `stepPending`, `stepFailed`.

## NcChecklist | Dati | NcChecklistItem

### Quando usarlo
Per obiettivi con avanzamento. I facoltativi non contano nel totale.

### Esempio
```dart
NcChecklist(
  onToggle: (i) => setState(() => done[i] = !done[i]),
  items: [
    NcChecklistItem(label: 'Arriva al molo', done: done[0]),
    NcChecklistItem(label: 'Finisci in 5 minuti', done: done[1], optional: true, detail: r'+$5,000'),
  ],
)
```

### Testi
`NcStrings.objectives` (titolo di default), `optional`.

## NcCarousel | Dati |

### Quando usarlo
Per contenuti in evidenza o elenchi orizzontali sfogliabili.

### Esempio
```dart
NcCarousel(
  height: 240,
  autoPlay: const Duration(seconds: 4),
  children: [for (final v in vehicles) NcMediaCard(title: v.name, image: v.photo)],
)
NcCarousel(height: 120, viewportFraction: 0.4, loop: false, showArrows: false, children: [...])
```

### Comportamento
- La riproduzione automatica si ferma con il mouse sopra. I rombi sotto sono cliccabili.

### Testi
`NcStrings.previousSlide`, `nextSlide`, `goToSlide`.

## NcStatBar | HUD |

### Quando usarlo
Per valori 0..1 in stile HUD: salute, armatura, stamina, progresso di un livello.

### Esempio
```dart
NcStatBar(label: 'Salute', value: health, color: NcColors.palmGreen)
const NcStatBar(label: 'Stamina', value: 0.7, segments: 20, height: 5)
```

## NcHeatLevel | HUD |

### Quando usarlo
Per un livello a stelle in sola lettura (allerta, difficoltà). Per farlo scegliere all'utente usa `NcRatingInput`.

### Esempio
```dart
NcHeatLevel(level: 3)
```

### Testi
`NcStrings.heatLevel(level, max)` per gli screen reader.

## NcMoneyCounter | HUD |

### Quando usarlo
Per importi che cambiano: il numero scorre fino al nuovo valore.

### Esempio
```dart
NcMoneyCounter(amount: cash)
NcMoneyCounter.format(2450000) // "2,450,000"
```
