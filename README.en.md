# Neon Coast UI

[Versione italiana](README.md)

Design system and widget library for Flutter: flat, square, midnight-blue interfaces,
pink accent, gold diamond, condensed uppercase titles. The tropical sunset stays for illustrations and details.

> Inspired by the visual mood of modern open-world games set in Florida. No third-party assets, logos,
> fonts or trademarks are included: everything is drawn in code.

**Documentation for every widget:** [doc/en/README.md](doc/en/README.md) (one page per widget with example, parameters, behaviour and the texts it uses), also [in Italian](doc/README.md).

## Installation

```yaml
dependencies:
  neon_coast_ui:
    path: ../neon_coast_ui   # or git: ...
```

```dart
import 'package:neon_coast_ui/neon_coast_ui.dart';

MaterialApp(
  theme: NcThemeData.dark(
    // optional, with the google_fonts package:
    displayFont: (s) => GoogleFonts.barlowCondensed(textStyle: s),
    bodyFont: (s) => GoogleFonts.figtree(textStyle: s),
    // or fonts registered in pubspec: displayFamily: 'Barlow Condensed'
    strings: NcStrings.english,
  ),
  home: ...,
);
```

## Tokens

| Group | Class | Content |
|---|---|---|
| Colours | `NcColors` | surfaces night / dusk / panel / line, accents rose / gold, text text / textMuted / textFaint, sunset and ocean for illustrations |
| Gradients | `NcGradients` | sunset, ocean, nightDrive, sky, money, glass |
| Spacing | `NcSpacing` | 4-point grid: xxs 2 → xxxl 48 |
| Radii | `NcRadii` | sm 2, md 4, lg 8, pill |
| Shadows | `NcShadows` | `glow(color)`, soft, lift |
| Motion | `NcMotion` | fast/normal/slow, curves snappy/smooth |
| Typography | `NcTypography` | hero, display, title, subtitle, body, label, caption, numeric, button |

From the `BuildContext`: `context.nc.typography.display`, `context.nc.primary`, `context.nc.primaryGradient`…
Customise with `NcThemeData.dark(override: NcTheme(...).copyWith(...))` — e.g. `glowIntensity: 1` to turn the neon halos back on (off by default).

## Widgets

| Widget | Description |
|---|---|
| `NcButton` | Variants primary / secondary / outline / ghost / danger / gradient, 3 sizes, loading, icon or free `leading` |
| `NcCard` | Flat panel; `accentTop` (coloured bar on top), `gradientBorder`, `blur` for the glass effect |
| `NcBrandMark`, `NcDiamond` | Gold diamond + label: brand mark and kicker |
| `NcTextToggle` | Text selector "Phone / Email" |
| `NcLink`, `NcRichText` | Text links and paragraphs with underlined links |
| `NcDividerText` | Divider with a centred label ("OR") |
| `NcOtpField` | Boxes for confirmation codes: digits only, paste, `onCompleted` |
| `NcDialog`, `showNcDialog`, `showNcConfirm` | Dialogs with an accent bar; yes/no confirmation, also destructive |
| `showNcBottomSheet` | Bottom panel with handle and title |
| `NcTabs` | Condensed tabs with a primary line under the active one |
| `NcCheckbox`, `NcRadio` | Square checkbox, diamond-shaped exclusive choice, with label and description |
| `NcAppBar`, `NcIconButton` | Top bar with automatic back and actions; icon button with diamond badge |
| `NcSelect`, `NcSelectItem` | Square dropdown with icons and descriptions, chosen item with pink bar; Esc closes |
| `NcSearchField` | Search with clear button and filtered suggestions |
| `NcAlert` | Info / success / warning / error alert with left bar, action and close |
| `NcProgressBar`, `NcSpinner` | Flat progress (also indeterminate); three pulsing diamonds |
| `NcSkeleton`, `NcSkeletonTile` | Loading placeholders with a sliding highlight |
| `NcEmptyState` | Empty state with diamond or icon, title, text and action |
| `NcSlider` | Square track with diamond handle, optional steps, keyboard |
| `NcStepper` | Quantity with − and +, with limits |
| `NcSegmented` | Choice between 2–4 options with a sliding solid block |
| `NcCalendar`, `NcDateField`, `showNcDatePicker` | Calendar (week from Monday, replaceable names), date field and picker dialog |
| `NcStatTile` | Big number with label and ▲/▼ change |
| `NcAccordion` | Sections that open and close, pink bar on the open one |
| `NcTable`, `NcLeaderboard`, `NcLeaderboardRow` | Table with header and hover; leaderboard with podium, highlighted "YOU" row and trend |
| `NcMediaCard` | Image (or any background) with overlaid text, badges and price |
| `NcTimeline` | Steps joined by diamonds: done, in progress (pulsing), to do, failed |
| `NcChecklist` | Objectives with progress; optional ones do not count toward the total |
| `NcTooltip`, `NcPopoverMenu` | Hint with pink border; context menu with pink bar and red destructive items |
| `NcTextFormField`, `NcSelectFormField`, `NcDateFormField`, `NcCheckboxFormField` | `Form` versions: `isRequired`, `validator`, `onSaved`, `reset` |
| `NcSideNav` | Expandable/collapsible side navigation, sections, badges, header and footer |
| `NcPagination` | Arrows, numbers with "…", compact "Page X of Y" mode |
| `NcBreadcrumbs` | Breadcrumb trail with links and current page |
| `NcCarousel` | Swipeable panels, arrows, diamonds, autoplay, peek of neighbours |
| `NcRatingInput` | Interactive stars with preview, keyboard, read-only |
| `NcImageUpload` | Drop area, previews, progress, limit; your app picks the file |
| `NcTagInput` | Tags with Enter/comma/Backspace, suggestions, limit |
| `NcGradientText`, `NcSectionTitle` | Gradient-filled text, section titles with diamond kicker |
| `NcBadge`, `NcChip` | Labels and filter chips |
| `NcTextField` | Square input, primary border on focus, helper or error text |
| `NcStatBar` | HUD bar with slanted segments (health, armour, progress) |
| `NcHeatLevel` | Alert level with pulsing stars |
| `NcMoneyCounter` | Animated money counter with separators |
| `NcNotification`, `NcToast.show()` | Smartphone-style notification, also as a toast sliding down from the top |
| `NcSwitch`, `NcListTile` | Square switch, settings row |
| `NcAvatar` | Square or round avatar with online dot |
| `NcBottomNav` | Navigation bar with primary indicator on top |
| `NcSunsetBackground` | Procedural illustration: sunset, striped sun, ocean, palms |

## Texts from outside

Every text the widgets show on their own (tooltips, "Confirm", month names, "Required field"…) lives in `NcStrings`. Each field has an Italian default; `NcStrings.english` provides the English set.

```dart
// Whole app
theme: NcThemeData.dark(strings: NcStrings.english),

// Only some texts, from your translations or from a server
theme: NcThemeData.dark(strings: NcStrings.english.copyWith(close: tr('close'), requiredField: tr('required'))),

// Change at runtime (e.g. language switch): rebuild the scope and the widgets update
MaterialApp(builder: (context, child) => NcStringsScope(strings: currentStrings, child: child!), ...)
```

Parameters of the single widgets (`hint`, `confirmLabel`, `app`…) always take precedence.

## Forms

```dart
Form(
  key: formKey,
  child: Column(children: [
    NcTextFormField(label: 'Email', isRequired: true, validator: NcValidators.email(tr('invalid_email')), onSaved: ...),
    NcSelectFormField<String>(label: 'Platform', isRequired: true, items: [...], onSaved: ...),
    NcDateFormField(label: 'Date of birth', isRequired: true, onSaved: ...),
    NcCheckboxFormField(label: 'I accept the terms', isRequired: true),
  ]),
);
```

The `isRequired` message comes from `NcStrings.requiredField`, so it follows the current language. You pass the other messages to the validators (`NcValidators.email`, `minLength`, `pattern`, `compose`).

## Gallery

```powershell
cd example; flutter run -d chrome
```

> On Windows, if the project sits in a very long path, `flutter build`/`flutter test`
> may fail because of the 260-character limit: move it to a shorter path.

## Regenerating the documentation

The parameter tables in `doc/` are read from the code; examples and notes live in `doc_src/widgets.md` (Italian) and `doc_src/widgets.en.md` (English), and the English translations of the code descriptions in `doc_src/api.en.md`. After changing a widget:

```powershell
cd tool/docgen; dart pub get; cd ../..
dart run tool/docgen/bin/docgen.dart --check     # reports missing descriptions, pages and translations
dart run tool/docgen/bin/docgen.dart --dump-en   # Italian texts to translate, in the api.en.md format
dart run tool/docgen/bin/docgen.dart             # rewrites doc/ and doc/en/
```

## License

[MIT](LICENSE).
