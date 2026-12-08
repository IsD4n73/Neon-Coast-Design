# English source of the widget documentation

Same structure as `widgets.md`: each `## Name | Category | Extra1, Extra2`
section becomes `doc/en/widgets/name.md`. Pages and extras must match the
Italian file (`--check` reports differences). Class and parameter
descriptions come from `api.en.md`.

## NcThemeData | System |

### When to use it
Always: it is the starting point. It builds the Material 3 `ThemeData` with colours, typography and the `NcTheme` extension, from which every widget reads its tokens.

### Example
```dart
MaterialApp(
  theme: NcThemeData.dark(
    displayFont: (s) => GoogleFonts.barlowCondensed(textStyle: s),
    bodyFont: (s) => GoogleFonts.figtree(textStyle: s),
    strings: NcStrings.english,
  ),
  home: const HomePage(),
);
```

### Notes
- Without external fonts the library uses the system font: for the condensed look pass `displayFont`/`displayFamily`.
- Inside widgets read the tokens with `context.nc` (e.g. `context.nc.primary`, `context.nc.typography.title`).
- `override` replaces the whole `NcTheme`: useful to change colours (`NcTheme(typography: …, primary: …)`) or turn the glow back on (`glowIntensity: 1`).

## NcStringsScope | System | NcStrings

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

## NcShadows | System |

### When to use it
For shadows consistent with the system in your own widgets: `NcShadows.soft` for panels, `NcShadows.lift` for hover, `NcShadows.glow(colour)` for the neon halo (off when `intensity` ≤ 0).

### Example
```dart
Container(
  decoration: BoxDecoration(
    boxShadow: NcShadows.glow(context.nc.primary, intensity: context.nc.glowIntensity),
  ),
);
```

## NcSectionTitle | Text and brand |

### When to use it
To open a page section: kicker with the diamond, condensed uppercase title, optional subtitle and a widget on the right.

### Example
```dart
NcSectionTitle(
  kicker: 'Garage',
  title: 'Your vehicles',
  subtitle: '4 free spots',
  trailing: NcButton(label: 'Add', size: NcButtonSize.small, onPressed: () {}),
)
```

## NcGradientText | Text and brand |

### When to use it
For a title or a word that should stand out with the sunset gradient. Use it sparingly: once per screen.

### Example
```dart
NcGradientText('SUNSET', style: context.nc.typography.display)
```

## NcBrandMark | Text and brand | NcDiamond

### When to use it
For the app's brand mark or as a kicker above a title: gold diamond + uppercase label in the primary colour.

### Example
```dart
const NcBrandMark(label: 'Coast Missions')
const NcBrandMark(label: 'New', size: 12, color: NcColors.oceanTeal)
const NcDiamond(size: 10) // just the diamond
```

## NcDividerText | Text and brand |

### When to use it
Between two alternatives, for example email login and social login.

### Example
```dart
const NcDividerText('or')
```

## NcRichText | Text and brand | NcSpan

### When to use it
For a small paragraph with inline links (terms, privacy, "learn more").

### Example
```dart
NcRichText([
  const NcSpan('By continuing you accept our '),
  NcSpan.link('Terms', () => openTerms()),
  const NcSpan(' and '),
  NcSpan.link('Privacy Policy', () => openPrivacy()),
  const NcSpan('.'),
])
```

### Notes
- Links are underlined, have the hand cursor and are announced as links to screen readers.

## NcLink | Text and brand |

### When to use it
For a standalone secondary text action ("Back to apps", "Resend code").

### Example
```dart
NcLink('Back to apps', onTap: () => Navigator.pop(context))
```

## NcTextToggle | Text and brand |

### When to use it
To choose discreetly between 2–3 modes above a field ("Phone / Email"). If the choice matters more, use `NcSegmented`.

### Example
```dart
NcTextToggle(
  options: const ['Phone', 'Email'],
  selected: mode,
  onChanged: (i) => setState(() => mode = i),
)
```

## NcButton | Buttons and actions |

### When to use it
For every action. Only one `primary` per screen; `secondary` for alternatives (e.g. social login), `outline`/`ghost` for minor actions, `danger` for destructive actions, `gradient` only for special moments.

### Example
```dart
NcButton(label: 'Accept', icon: Icons.flag_outlined, onPressed: accept)
NcButton(label: 'Google', variant: NcButtonVariant.secondary, expand: true, leading: googleLogo, onPressed: signIn)
NcButton(label: 'Sending', loading: true, onPressed: send)
const NcButton(label: 'Disabled', onPressed: null)
```

### Values
- `NcButtonVariant`: `primary`, `secondary`, `outline`, `ghost`, `danger`, `gradient`.
- `NcButtonSize`: `small` (34 px), `medium` (46 px), `large` (54 px).

### Behaviour
- Hover: it lightens; press: it darkens and shrinks slightly.
- With `onPressed: null` it is semi-transparent with a "not allowed" cursor; with `loading` it shows the spinner and does not respond.
- The label is always uppercase and is truncated with "…" if there is not enough room.

## NcIconButton | Buttons and actions |

### When to use it
For icon-only actions in bars and toolbars. Always set a `tooltip`: it is also the name read by screen readers.

### Example
```dart
NcIconButton(icon: Icons.search_rounded, tooltip: 'Search', onPressed: openSearch)
NcIconButton(icon: Icons.notifications_none_rounded, tooltip: 'Notifications', badge: true, onPressed: openInbox)
```

## NcChip | Buttons and actions |

### When to use it
For selectable filters and categories.

### Example
```dart
Wrap(spacing: 8, children: [
  for (final c in ['All', 'Cars', 'Bikes'])
    NcChip(label: c, selected: filter == c, onTap: () => setState(() => filter = c)),
])
```

## NcBadge | Buttons and actions |

### When to use it
For short, non-interactive labels: status, novelty, price.

### Example
```dart
const NcBadge(label: 'New', solid: true)
const NcBadge(label: 'Sale', color: NcColors.oceanTeal, icon: Icons.sell_outlined)
```

## NcCard | Containers and content |

### When to use it
As the base panel to group content. `accentTop` to add emphasis (forms, dialogs, highlighted items); `blur` only over illustrations or images.

### Example
```dart
NcCard(
  accentTop: true,
  child: Column(children: [...]),
)
NcCard(onTap: openDetail, child: ...) // clickable card
```

## NcMediaCard | Containers and content |

### When to use it
For visual items (vehicles, properties, places) with a full-bleed image and overlaid text.

### Example
```dart
NcMediaCard(
  kicker: 'Property',
  title: 'Beachfront villa',
  subtitle: '3 bedrooms · pool',
  image: const AssetImage('assets/villa.jpg'),
  badges: const [NcBadge(label: 'New', solid: true)],
  trailing: Text(r'$2.45M'),
  onTap: openVilla,
)
```

### Notes
- Instead of `image` you can pass `background`: any widget (gradient, `NcSunsetBackground`, video…).
- A dark veil at the bottom keeps the text legible.

## NcListTile | Containers and content |

### When to use it
For list and settings rows: icon in a coloured square, title, subtitle and a control on the right.

### Example
```dart
NcListTile(
  icon: Icons.notifications_none_rounded,
  title: 'Notifications',
  subtitle: 'Messages and calls',
  trailing: NcSwitch(value: on, onChanged: (v) => setState(() => on = v)),
)
```

## NcAvatar | Containers and content |

### When to use it
For people and contacts. Square by default, consistent with the style; round with `shape: NcAvatarShape.circle`.

### Example
```dart
const NcAvatar(initials: 'RK', online: true)
NcAvatar(image: NetworkImage(url), size: 56, shape: NcAvatarShape.circle)
```

## NcAccordion | Containers and content | NcAccordionItem

### When to use it
For FAQs and optional details: it shows only the titles and opens the content on demand.

### Example
```dart
NcAccordion(
  initiallyOpen: const {0},
  items: const [
    NcAccordionItem(title: 'How do I earn money?', body: 'Complete missions…', icon: Icons.help_outline),
    NcAccordionItem(title: 'Details', child: MyDetails()),
  ],
)
```

### Behaviour
- One section open at a time; with `allowMultiple: true` several.
- The open section has the pink bar on the left; the + icon rotates into ×. The "expanded" state is announced to screen readers.

## NcSunsetBackground | Containers and content |

### When to use it
As the background of covers, headers or loading screens. It is drawn in code: no assets.

### Example
```dart
SizedBox(
  height: 400,
  child: NcSunsetBackground(
    dim: 0.2,
    child: SafeArea(child: MyHeroContent()),
  ),
)
```

## NcTextField | Forms |

### When to use it
For free text input. Inside a `Form` use `NcTextFormField`.

### Example
```dart
NcTextField(
  label: 'Code name',
  hint: 'E.g. Sunset Rider',
  icon: Icons.badge_outlined,
  helperText: 'Visible to other players.',
  onChanged: (v) => name = v,
)
```

### Behaviour
- 2 px pink border on focus, red with `errorText` (which replaces `helperText`).

## NcSearchField | Forms |

### When to use it
To search a list. With `suggestions` it offers the entries that contain the typed text.

### Example
```dart
NcSearchField(
  hint: 'Search a contact…',
  suggestions: contacts,
  onChanged: (q) => setState(() => query = q),
  onSuggestionSelected: openContact,
)
```

### Texts
`NcStrings.searchHint` (default placeholder), `NcStrings.clear` (tooltip of the X).

## NcSelect | Forms | NcSelectItem

### When to use it
To choose one item out of 4 or more. For 2–4 always-visible options use `NcSegmented` or `NcRadio`.

### Example
```dart
NcSelect<String>(
  label: 'Platform',
  value: platform,
  onChanged: (v) => setState(() => platform = v),
  items: const [
    NcSelectItem(value: 'pc', label: 'PC', icon: Icons.computer_outlined),
    NcSelectItem(value: 'console', label: 'Console', description: 'Latest generation'),
  ],
)
```

### Behaviour
- The dropdown opens below the field, as wide as the field; it closes on choice, on a tap outside or with Esc.
- The chosen item has the pink bar on the left and the check mark.

### Texts
`NcStrings.selectHint` (default placeholder).

## NcOtpField | Forms |

### When to use it
For confirmation codes (SMS, email, 2FA).

### Example
```dart
NcOtpField(
  autofocus: true,
  errorText: wrong ? 'Invalid code.' : null,
  onCompleted: (code) => verify(code),
)
```

### Behaviour
- A single invisible field receives the input: paste, delete, numeric keyboard and SMS code autofill (`AutofillHints.oneTimeCode`) all work.
- Accepts digits only. The boxes shrink if there is not enough room.

## NcDateField | Forms | showNcDatePicker, ncFormatDate

### When to use it
To enter a date: tap the field and the calendar opens in a dialog. Inside a `Form` use `NcDateFormField`.

### Example
```dart
NcDateField(
  label: 'Date of birth',
  value: birth,
  firstDate: DateTime(1940),
  lastDate: DateTime.now(),
  onChanged: (d) => setState(() => birth = d),
)

// Or just the dialog
final d = await showNcDatePicker(context, initialDate: DateTime.now());
```

### Texts
`NcStrings.dateHint`, `pickDate`, `confirm`, `cancel`, `months`, `weekdays`, `previousMonth`, `nextMonth`.

## NcCalendar | Forms | NcDateNames

### When to use it
Monthly calendar placed directly in the page (bookings, events). For a compact field use `NcDateField`.

### Example
```dart
NcCalendar(
  selected: day,
  firstDate: DateTime.now(),
  onChanged: (d) => setState(() => day = d),
)
```

### Notes
- Week starts on Monday. Today is outlined in pink; days outside `firstDate`–`lastDate` are dimmed and not selectable.
- Months and days come from `NcStrings` (`months`, `weekdays`); `names` replaces them for this calendar only.

## NcCheckbox | Forms |

### When to use it
For independent options that can be switched on. Inside a `Form` use `NcCheckboxFormField`.

### Example
```dart
NcCheckbox(
  value: newsletter,
  label: 'Newsletter',
  description: 'One email a week.',
  onChanged: (v) => setState(() => newsletter = v),
)
```

### Behaviour
- The whole row (box + label) is tappable. `onChanged: null` disables it.

## NcRadio | Forms |

### When to use it
For an exclusive choice between a few options, all visible. The mark is a diamond, consistent with the brand.

### Example
```dart
for (final d in ['easy', 'normal', 'hard'])
  NcRadio<String>(
    value: d,
    groupValue: difficulty,
    label: d,
    onChanged: (v) => setState(() => difficulty = v),
  )
```

## NcSwitch | Forms |

### When to use it
For on/off settings that take effect immediately.

### Example
```dart
NcSwitch(value: radio, onChanged: (v) => setState(() => radio = v))
```

## NcSlider | Forms |

### When to use it
For values in a range where position matters more than the exact number (volume, sensitivity).

### Example
```dart
NcSlider(
  label: 'Volume',
  value: volume,
  divisions: 10,
  onChanged: (v) => setState(() => volume = v),
)
NcSlider(
  label: 'Sensitivity',
  value: sens, min: 1, max: 10,
  valueLabel: (v) => v.toStringAsFixed(1),
  onChanged: (v) => setState(() => sens = v),
)
```

### Behaviour
- Drag it, tap the track, or adjust it with the arrow keys (it gets focus after a tap).
- For screen readers it is a slider with "increase/decrease".

## NcStepper | Forms |

### When to use it
For small whole quantities (1–99).

### Example
```dart
NcStepper(label: 'Magazines', value: qty, min: 0, max: 10, onChanged: (v) => setState(() => qty = v))
```

### Texts
`NcStrings.increase`, `decrease` (button tooltips).

## NcSegmented | Forms |

### When to use it
To choose between 2–4 always-visible options (period, view).

### Example
```dart
NcSegmented<String>(
  value: period,
  onChanged: (v) => setState(() => period = v),
  segments: const [('day', 'Day'), ('week', 'Week'), ('month', 'Month')],
)
```

### Notes
- Without `expand` each segment is `segmentWidth` wide; with `expand` they share the width.

## NcRatingInput | Forms |

### When to use it
To ask for a rating, or to show it read-only (`onChanged: null`).

### Example
```dart
NcRatingInput(value: rating, onChanged: (v) => setState(() => rating = v))
const NcRatingInput(value: 3, onChanged: null, size: 18)
```

### Behaviour
- Hover preview; tapping the chosen star again clears it (turn off with `allowClear: false`); arrow keys.

### Texts
`NcStrings.rating(value, max)` for screen readers.

## NcTagInput | Forms |

### When to use it
For multiple free values (tags, keywords, recipients).

### Example
```dart
NcTagInput(
  label: 'Tags',
  tags: tags,
  maxTags: 6,
  suggestions: const ['Stealth', 'Night'],
  onChanged: (t) => setState(() => tags = t),
)
```

### Behaviour
- Enter or comma adds; Backspace on the empty field removes the last one; duplicates (also with different casing) are ignored.
- Once `maxTags` is reached the text field disappears and the limit message is shown.

### Texts
`NcStrings.addTagHint`, `remove(tag)`, `maxItems(max)`.

## NcImageUpload | Forms |

### When to use it
To upload one or more images. The library does not pick files: your app does it in `onAdd` (with `image_picker`, `file_picker`, the camera…), so there are no dependencies.

### Example
```dart
NcImageUpload(
  label: 'Vehicle photos',
  images: images,
  maxImages: 4,
  uploadProgress: progress, // null when not uploading
  onAdd: () async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (file != null) upload(file);
  },
  onRemove: (i) => setState(() => images.removeAt(i)),
)
```

### Texts
`NcStrings.addImage`, `addImageHint`, `uploading`, `remove`, `maxItems`.

## NcTextFormField | Form fields | NcValidators

### When to use it
Like `NcTextField`, but inside a `Form`: validation, `onSaved` and `reset`.

### Example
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
    NcButton(label: 'Save', onPressed: () {
      if (formKey.currentState!.validate()) formKey.currentState!.save();
    }),
  ]),
);
```

### Notes
- The `isRequired` message is `NcStrings.requiredField` and follows the current language even after the error has appeared.
- `validator` receives the value only when the field is not empty or not required.

## NcSelectFormField | Form fields |

### Example
```dart
NcSelectFormField<String>(
  label: 'Platform',
  isRequired: true,
  items: const [NcSelectItem(value: 'pc', label: 'PC')],
  onSaved: (v) => data.platform = v,
)
```

## NcDateFormField | Form fields |

### Example
```dart
NcDateFormField(
  label: 'Date of birth',
  isRequired: true,
  lastDate: DateTime.now(),
  validator: (d) => d != null && isAdult(d) ? null : tr('must_be_adult'),
  onSaved: (d) => data.birth = d,
)
```

## NcCheckboxFormField | Form fields |

### When to use it
For checkboxes that must be validated, typically accepting the terms (`isRequired: true` = must be checked).

### Example
```dart
NcCheckboxFormField(label: 'I accept the terms of service', isRequired: true)
```

## NcAppBar | Navigation |

### When to use it
As the top bar of inner pages. At the top of main pages you can use an `NcBrandMark` as `titleWidget`.

### Example
```dart
Scaffold(
  appBar: NcAppBar(
    title: 'Garage',
    actions: [NcIconButton(icon: Icons.search_rounded, tooltip: 'Search', onPressed: openSearch)],
  ),
)
```

### Behaviour
- If the page can go back it shows the arrow by itself (tooltip `NcStrings.back`).

## NcBottomNav | Navigation | NcNavItem

### When to use it
Main navigation on phones, 3–5 items. On tablet and desktop use `NcSideNav`.

### Example
```dart
Scaffold(
  bottomNavigationBar: NcBottomNav(
    currentIndex: tab,
    onTap: (i) => setState(() => tab = i),
    items: const [
      NcNavItem(icon: Icons.map_outlined, label: 'Map'),
      NcNavItem(icon: Icons.person_outline, label: 'Profile'),
    ],
  ),
)
```

## NcSideNav | Navigation | NcSideNavItem

### When to use it
Main navigation on tablet and desktop. Collapse it to icons only when space is short.

### Example
```dart
Row(children: [
  NcSideNav(
    expanded: expanded,
    onToggleExpanded: () => setState(() => expanded = !expanded),
    selectedIndex: index,
    onSelected: (i) => setState(() => index = i),
    header: const NcBrandMark(label: 'Coast'),
    items: const [
      NcSideNavItem(icon: Icons.map_outlined, label: 'Map', section: 'Game'),
      NcSideNavItem(icon: Icons.flag_outlined, label: 'Missions', badge: '3'),
    ],
  ),
  Expanded(child: content),
])
```

### Behaviour
- Collapsed: labels appear in tooltips, sections become lines, badges a gold diamond.

### Texts
`NcStrings.expandMenu`, `collapseMenu`.

## NcTabs | Navigation |

### When to use it
To switch between views of the same content (Cars / Bikes / Boats).

### Example
```dart
NcTabs(
  tabs: const ['Cars', 'Bikes', 'Boats'],
  selected: tab,
  expand: true,
  onChanged: (i) => setState(() => tab = i),
)
```

### Notes
- Without `expand` tabs have their own width and, if they do not fit, scroll horizontally.

## NcBreadcrumbs | Navigation | NcBreadcrumb

### When to use it
On deep pages on desktop, to show where the user is and go back several levels.

### Example
```dart
NcBreadcrumbs(items: [
  NcBreadcrumb('Home', icon: Icons.home_outlined, onTap: goHome),
  NcBreadcrumb('Garage', onTap: goGarage),
  const NcBreadcrumb('Sunset GT coupé'),
])
```

### Texts
`NcStrings.breadcrumbs` (name of the region for screen readers).

## NcPagination | Navigation |

### When to use it
For long lists split into pages. On narrow screens use `compact: true`.

### Example
```dart
NcPagination(page: page, totalPages: 12, onChanged: (p) => setState(() => page = p))
```

### Behaviour
- With few pages (up to `2 × siblings + 5`) it shows them all; otherwise first, last and the ones near the current, with "…".
- `NcPagination.pagesFor(page, total, siblings)` returns the same list, useful for tests or custom layouts.

### Texts
`NcStrings.previousPage`, `nextPage`, `pageOf`, `goToPage`.

## NcPopoverMenu | Navigation | NcMenuItem

### When to use it
For secondary actions on an item (the "⋮" menu).

### Example
```dart
NcPopoverMenu(
  anchor: NcIconButton(icon: Icons.more_vert_rounded, tooltip: 'More', onPressed: () {}),
  items: [
    NcMenuItem(label: 'Share', icon: Icons.share_outlined, onTap: share),
    NcMenuItem(label: 'Block', icon: Icons.block_rounded, destructive: true, onTap: block),
  ],
)
```

### Behaviour
- It opens below the anchor (right-aligned by default), with the pink bar on top; it closes on choice, on a tap outside or with Esc.

## NcDialog | Overlays and feedback | showNcDialog, showNcConfirm

### When to use it
For confirmations and choices that block the flow. For messages that need no answer use `NcToast` or `NcAlert`.

### Example
```dart
final ok = await showNcConfirm(
  context,
  title: 'Sell the villa?',
  message: 'This cannot be undone.',
  confirmLabel: 'Sell',
  destructive: true,
);

showNcDialog(context, builder: (ctx) => NcDialog(
  title: 'Details',
  content: MyContent(),
  actions: [NcButton(label: 'Close', expand: true, onPressed: () => Navigator.pop(ctx))],
));
```

### Texts
`NcStrings.confirm`, `cancel`, `close` (barrier label for screen readers).

## showNcBottomSheet | Overlays and feedback |

Opens a panel that slides up from the bottom, with a handle, a pink bar on top and an optional title.

### When to use it
For context-related choices and actions on phones (filters, options, picking from a list).

### Example
```dart
showNcBottomSheet<void>(
  context,
  title: 'Choose the radio',
  builder: (ctx) => MyRadioList(),
);
```

## NcNotification | Overlays and feedback | NcToast

### When to use it
For smartphone-style notifications: fixed in a list (`NcNotification`) or temporary ones that slide down from the top (`NcToast.show`).

### Example
```dart
NcToast.show(
  context,
  title: 'New mission',
  message: 'Reach the pier before sunset.',
  icon: Icons.flag_outlined,
);
```

### Texts
`NcStrings.notificationApp`, `notificationNow` (defaults of `app` and `time`).

## NcTooltip | Overlays and feedback |

### When to use it
To explain icons and controls without text. `NcIconButton` already has its own `tooltip`.

### Example
```dart
NcTooltip(message: 'Call', child: Icon(Icons.call_outlined))
```

## NcAlert | Overlays and feedback |

### When to use it
For in-page messages that must stay visible (updates, connection errors, warnings).

### Example
```dart
NcAlert(
  type: NcAlertType.danger,
  title: 'Connection lost',
  message: 'Unable to reach the server.',
  actionLabel: 'Retry',
  onAction: retry,
  onClose: () => setState(() => hidden = true),
)
```

### Values
`NcAlertType`: `info` (teal), `success` (green), `warning` (gold), `danger` (red).

### Texts
`NcStrings.close` (tooltip of the X).

## NcProgressBar | Overlays and feedback |

### When to use it
For measurable progress (`value` 0..1) or waits of unknown length (`value: null`).

### Example
```dart
NcProgressBar(label: 'Download', value: 0.42)
const NcProgressBar(label: 'Connecting to server') // indeterminate
```

## NcSpinner | Overlays and feedback |

### When to use it
For short waits without progress, next to a text ("Loading…").

### Example
```dart
const NcSpinner()
```

### Texts
`NcStrings.loading` for screen readers.

## NcSkeleton | Overlays and feedback | NcSkeletonTile

### When to use it
In place of content while it loads, with the same shape: the user understands what is coming.

### Example
```dart
if (loading)
  for (var i = 0; i < 3; i++) const NcSkeletonTile()
else
  ...items.map(MyTile.new),

const NcSkeleton(width: 120, height: 14)
const NcSkeleton.line()
const NcSkeleton.square(size: 44)
```

## NcEmptyState | Overlays and feedback |

### When to use it
For empty lists and pages: explains why it is empty and what to do.

### Example
```dart
NcEmptyState(
  title: 'Empty garage',
  message: 'Complete a mission to get a vehicle.',
  actionLabel: 'Find vehicles',
  onAction: openShop,
)
```

## NcStatTile | Data |

### When to use it
For key numbers in dashboards and profiles.

### Example
```dart
const NcStatTile(label: 'Net worth', value: r'$2.6M', delta: 12, caption: 'this week')
const NcStatTile(label: 'Average alert', value: '1.8', delta: -20, invertDelta: true)
```

### Notes
- Positive `delta` ▲ green, negative ▼ red; with `invertDelta` the colours flip (for metrics where going down is good).
- The value shrinks to fit the space instead of wrapping.

## NcTable | Data | NcTableColumn

### When to use it
For short tabular data (transactions, multi-column lists). For long lists add `NcPagination`.

### Example
```dart
NcTable(
  columns: const [
    NcTableColumn('Date', width: 64),
    NcTableColumn('Transaction', flex: 3),
    NcTableColumn('Amount', flex: 2, numeric: true),
  ],
  rows: [
    ['12/11', 'Pickup sale', '+\$42,000'],
    ['10/11', 'Repairs', Text('−\$3,200', style: TextStyle(color: NcColors.danger))],
  ],
  onRowTap: openRow,
)
```

## NcLeaderboard | Data | NcLeaderboardRow

### When to use it
For leaderboards.

### Example
```dart
NcLeaderboard(
  title: 'Weekly leaderboard',
  rows: const [
    NcLeaderboardRow(rank: 1, name: 'Marisol', score: r'$3.2M', trend: 1),
    NcLeaderboardRow(rank: 4, name: 'You', score: r'$2.6M', isMe: true),
  ],
)
```

### Notes
- Top three: gold, silver, bronze rank; the first has the diamond. The `isMe` row is highlighted with the pink bar and the `NcStrings.you` label.

## NcTimeline | Data | NcTimelineStep

### When to use it
For sequences of steps with a status (missions, orders, onboarding).

### Example
```dart
const NcTimeline(steps: [
  NcTimelineStep(title: 'Meet Ricky', time: '21:40', status: NcStepStatus.done),
  NcTimelineStep(title: 'Reach the pier', status: NcStepStatus.active),
  NcTimelineStep(title: 'Getaway'),
])
```

### Values
`NcStepStatus`: `done`, `active` (the diamond pulses), `pending`, `failed`.

### Texts
`NcStrings.stepDone`, `stepActive`, `stepPending`, `stepFailed`.

## NcChecklist | Data | NcChecklistItem

### When to use it
For objectives with progress. Optional ones do not count toward the total.

### Example
```dart
NcChecklist(
  onToggle: (i) => setState(() => done[i] = !done[i]),
  items: [
    NcChecklistItem(label: 'Reach the pier', done: done[0]),
    NcChecklistItem(label: 'Finish in 5 minutes', done: done[1], optional: true, detail: r'+$5,000'),
  ],
)
```

### Texts
`NcStrings.objectives` (default title), `optional`.

## NcCarousel | Data |

### When to use it
For featured content or swipeable horizontal lists.

### Example
```dart
NcCarousel(
  height: 240,
  autoPlay: const Duration(seconds: 4),
  children: [for (final v in vehicles) NcMediaCard(title: v.name, image: v.photo)],
)
NcCarousel(height: 120, viewportFraction: 0.4, loop: false, showArrows: false, children: [...])
```

### Behaviour
- Autoplay pauses while the mouse is over it. The diamonds below are clickable.

### Texts
`NcStrings.previousSlide`, `nextSlide`, `goToSlide`.

## NcStatBar | HUD |

### When to use it
For 0..1 values in HUD style: health, armour, stamina, level progress.

### Example
```dart
NcStatBar(label: 'Health', value: health, color: NcColors.palmGreen)
const NcStatBar(label: 'Stamina', value: 0.7, segments: 20, height: 5)
```

## NcHeatLevel | HUD |

### When to use it
For a read-only star level (alert, difficulty). To let the user choose, use `NcRatingInput`.

### Example
```dart
NcHeatLevel(level: 3)
```

### Texts
`NcStrings.heatLevel(level, max)` for screen readers.

## NcMoneyCounter | HUD |

### When to use it
For amounts that change: the number rolls to the new value.

### Example
```dart
NcMoneyCounter(amount: cash)
NcMoneyCounter.format(2450000) // "2,450,000"
```
