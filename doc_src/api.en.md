English translations of the descriptions read from the code (class and
parameter doc comments are in Italian). One entry per key:

  @@ Symbol            class description
  @@ Symbol.param      parameter description
  @@ *.param           shared description for parameters without their own doc

`dart run tool/docgen/bin/docgen.dart --check` lists missing entries; `--dump-en`
prints the Italian source texts in this same format.

@@ NcThemeData
Builds a complete Material 3 `ThemeData` in the Neon Coast style.

@@ NcStringsScope
Replaces the texts for the whole subtree. Rebuild it with different
`strings` (e.g. when the language changes, or after downloading them from a
server) and the widgets update immediately.

@@ NcStringsScope.strings
Texts to use in the subtree.

@@ NcStrings
Every text the widgets show on their own (tooltips, default labels, states,
month names…). They are passed from outside:

* for the whole app with `NcThemeData.dark(strings: ...)`;
* for a subtree, or to change them at runtime, with `NcStringsScope`.

Each field has an Italian default, so you only override what you need:
`NcStrings(close: tr('close'), back: tr('back'))`. For English there is
`NcStrings.english`; for other languages start from either with `copyWith`
or build one from scratch with your own translations.

@@ NcStrings.back
Tooltip of the back arrow (NcAppBar).

@@ NcStrings.close
Tooltip of the close X (NcAlert) and label of the dialog barrier.

@@ NcStrings.clear
Tooltip of the button that clears the search.

@@ NcStrings.confirm
Confirm button of showNcConfirm and of the calendar.

@@ NcStrings.cancel
Cancel button of showNcConfirm and of the calendar.

@@ NcStrings.loading
Name of NcSpinner for screen readers.

@@ NcStrings.selectHint
Placeholder of NcSelect without a value.

@@ NcStrings.searchHint
Placeholder of NcSearchField.

@@ NcStrings.increase
Tooltip of the + of NcStepper.

@@ NcStrings.decrease
Tooltip of the − of NcStepper.

@@ NcStrings.pickDate
Default title of the calendar dialog.

@@ NcStrings.dateHint
Placeholder of NcDateField without a date.

@@ NcStrings.previousMonth
Tooltip of the calendar's "previous month" arrow.

@@ NcStrings.nextMonth
Tooltip of the calendar's "next month" arrow.

@@ NcStrings.months
12 names, January to December.

@@ NcStrings.weekdays
7 initials, Monday to Sunday.

@@ NcStrings.notificationApp
Default app name in NcNotification and NcToast.

@@ NcStrings.notificationNow
Default time in NcNotification ("now").

@@ NcStrings.objectives
Default title of NcChecklist.

@@ NcStrings.optional
Label of optional objectives in NcChecklist.

@@ NcStrings.you
Label of the user's own row in NcLeaderboardRow.

@@ NcStrings.stepDone
"Done" state of NcTimeline (screen readers).

@@ NcStrings.stepActive
"In progress" state of NcTimeline (also shown as a visible label).

@@ NcStrings.stepPending
"To do" state of NcTimeline (screen readers).

@@ NcStrings.stepFailed
"Failed" state of NcTimeline (screen readers).

@@ NcStrings.requiredField
Message of empty form fields with isRequired.

@@ NcStrings.previousPage
Tooltip of NcPagination's left arrow.

@@ NcStrings.nextPage
Tooltip of NcPagination's right arrow.

@@ NcStrings.pageOf
"Page X of Y": compact mode of NcPagination and screen readers.

@@ NcStrings.goToPage
Name of the page numbers for screen readers.

@@ NcStrings.previousSlide
Tooltip of NcCarousel's left arrow.

@@ NcStrings.nextSlide
Tooltip of NcCarousel's right arrow.

@@ NcStrings.goToSlide
Name of NcCarousel's diamond indicators for screen readers.

@@ NcStrings.expandMenu
Tooltip of the button that expands NcSideNav.

@@ NcStrings.collapseMenu
Tooltip of the button that collapses NcSideNav.

@@ NcStrings.breadcrumbs
Name of the NcBreadcrumbs region for screen readers.

@@ NcStrings.addImage
Text of NcImageUpload's drop area.

@@ NcStrings.addImageHint
Secondary text of the empty drop area.

@@ NcStrings.uploading
Text of the uploading tile in NcImageUpload.

@@ NcStrings.addTagHint
Placeholder of NcTagInput with no tags.

@@ NcStrings.remove
Tooltip of the X buttons that remove tags and images.

@@ NcStrings.maxItems
Message when NcTagInput or NcImageUpload are full.

@@ NcStrings.heatLevel
Description of NcHeatLevel for screen readers.

@@ NcStrings.rating
Value of NcRatingInput for screen readers.

@@ NcShadows
System shadows: soft for panels, lift for hover, glow for the neon halo.

@@ NcSectionTitle
Section title: kicker with the diamond and a condensed uppercase title.

@@ NcGradientText
Text filled with a gradient (the theme's sunset by default).

@@ NcBrandMark
Brand mark / kicker: gold diamond + uppercase label in the primary colour.

@@ NcBrandMark.diamondColor
Colour of the diamond; defaults to the theme accent (gold).

@@ NcDiamond
Solid diamond, the system's signature graphic element.

@@ NcDividerText
Horizontal divider with a label in the middle (e.g. "OR").

@@ NcRichText
Small paragraph with underlined inline links
(e.g. "You accept our Terms and Privacy Policy").

@@ NcSpan
A piece of `NcRichText`: plain text or an underlined link.

@@ NcLink
Standalone text link (e.g. "Back to apps").

@@ NcTextToggle
Text selector between a few options: "Phone / Email".
The active option is bright and bold, the others dimmed.

@@ NcButton
Flat, square button with condensed uppercase text.
It lightens on hover and darkens when pressed.

@@ NcButton.size
Height and text size: small, medium or large.

@@ NcButton.leading
Any widget before the text (e.g. a logo). Takes precedence over `icon`.

@@ NcIconButton
Square icon-only button, for bars and toolbars.

@@ NcIconButton.bordered
Border and background always visible (not only on hover).

@@ NcIconButton.badge
Shows a small gold diamond in the top-right corner (e.g. new notifications).

@@ NcChip
Selectable chip for filters and categories.

@@ NcChip.selected
Active chip: filled with the primary colour.

@@ NcBadge
Compact label (e.g. "NEW", "HOT", "+$500").

@@ NcCard
Flat panel with a thin border. Options:
- `accentTop`: coloured bar at the top (primary colour or `accentColor`);
- `gradientBorder`: border with the theme gradient;
- `blur` > 0: frosted-glass effect over illustrated content.

@@ NcMediaCard
Card with a full-bleed image and text overlaid at the bottom
(vehicles, properties, places). On hover the image zooms in slightly.

@@ NcMediaCard.background
Alternative to the image: any widget (gradient, illustration).

@@ NcMediaCard.trailing
Bottom right, for example the price.

@@ NcMediaCard.badges
Top left, for example NcBadge.

@@ NcMediaCard.aspectRatio
Width/height ratio of the card.

@@ NcListTile
Settings row: icon, title, subtitle, control on the right.

@@ NcListTile.iconColor
Colour of the icon and its square; defaults to the primary.

@@ NcAvatar
Square (default) or round avatar, with optional border and "online" indicator.

@@ NcAccordion
Sections that open and close. The open section has the primary bar
on the left.

@@ NcAccordion.allowMultiple
Allows several sections to be open at once.

@@ NcAccordion.initiallyOpen
Indices of the sections open at start.

@@ NcAccordionItem
Item of `NcAccordion`.

@@ NcAccordionItem.body
Text of the open section; alternatively child.

@@ NcSunsetBackground
Illustrated background: sunset sky, striped retro sun, ocean with
reflections and palm silhouettes. All drawn in code.

@@ NcSunsetBackground.horizon
Vertical position of the horizon (0..1).

@@ NcSunsetBackground.dim
Dark veil over the illustration to improve legibility (0..1).

@@ NcTextField
Square text field: dark background, border turns primary on focus,
helper or error text below.

@@ NcSearchField
Search field: magnifier icon, clear button and, if provided,
filtered suggestions in a dropdown below the field.

@@ NcSearchField.suggestions
Full list: the field shows the entries that contain the typed text.

@@ NcSelect
Square dropdown menu.

@@ NcSelectItem
An item of `NcSelect`.

@@ NcSelectItem.value
Value returned by onChanged when this item is chosen.

@@ NcSelectItem.label
Text of the item, also shown in the field when it is chosen.

@@ NcOtpField
Boxes for a confirmation code (OTP). A single invisible field receives the
input, so paste, delete and the numeric keyboard work normally.

@@ NcDateField
Date field: looks like an input and opens `showNcDatePicker` when tapped.

@@ showNcDatePicker
Opens the calendar in an `NcDialog`. Returns the date or null.

@@ ncFormatDate
Short dd/mm/yyyy format.

@@ NcCalendar
Monthly calendar: week starts on Monday, chosen day filled with the primary,
today outlined, days out of range dimmed and not selectable.

@@ NcCalendar.names
Null = months and days from NcStrings.

@@ NcDateNames
Names used by the calendar and date field. Italian defaults, replaceable.

@@ NcDateNames.months
12 names, January to December.

@@ NcDateNames.weekdays
Initials from Monday to Sunday.

@@ NcCheckbox
Square checkbox.

@@ NcRadio
Exclusive choice. The mark is a diamond, consistent with the brand.

@@ NcRadio.groupValue
Value currently chosen in the group: this radio is active if it equals value.

@@ NcSwitch
Square switch: primary track when on.

@@ NcSlider
Square slider: flat track, primary fill, diamond handle.
Drag it, tap it or adjust it with the arrow keys.

@@ NcSlider.divisions
Number of steps; null = continuous.

@@ NcSlider.valueLabel
Text of the value shown right of the label; null = percentage.

@@ NcSlider.onChangeEnd
Called at the end of a drag or tap, with the final value.

@@ NcStepper
Quantity with − and +: three square blocks side by side.

@@ NcSegmented
Choice between 2–4 options: a solid primary block slides under
the active option.

@@ NcSegmented.segments
Value → label pairs, in display order.

@@ NcSegmented.segmentWidth
Width of each segment when `expand` is false.

@@ NcRatingInput
Interactive star rating: hover preview, arrow keys,
tap the chosen star again to clear.
With `onChanged` null it is read-only.

@@ NcRatingInput.allowClear
Tapping the already chosen star clears the rating.

@@ NcTagInput
Field for multiple tags: Enter or comma adds, Backspace on the empty
field removes the last one. Suggestions appear below as chips.

@@ NcTagInput.maxTags
Maximum number of tags; once reached, the field disappears.

@@ NcImageUpload
Dependency-free image upload: the widget shows previews and states,
while your app picks the file in `onAdd`
(with image_picker, file_picker, the camera…).

@@ NcImageUpload.onAdd
Called when the drop area is tapped; null = disabled.

@@ NcImageUpload.maxImages
Maximum number of images (including the one uploading).

@@ NcImageUpload.uploadProgress
0..1 while an image is uploading; null = no upload.

@@ NcImageUpload.tileSize
Side of the square previews.

@@ NcTextFormField
`NcTextField` inside a `Form`: validation, `onSaved`, `reset`.

@@ NcValidators
Ready-made validators. You pass the message, so it comes from your
translations or wherever you prefer.

@@ NcSelectFormField
`NcSelect` inside a `Form`.

@@ NcDateFormField
`NcDateField` inside a `Form`.

@@ NcCheckboxFormField
`NcCheckbox` inside a `Form`. With `isRequired` it must be checked
(e.g. accepting the terms).

@@ NcAppBar
Top bar: automatic back arrow, title (or brand), actions.

@@ NcAppBar.titleWidget
Alternative to `title`, for example an NcBrandMark.

@@ NcAppBar.automaticallyImplyLeading
Shows the back arrow automatically if the page can go back.

@@ NcAppBar.transparent
No background or border: to sit on top of an illustration.

@@ NcBottomNav
Bottom navigation bar: dark panel, active item with the primary bar
on top and condensed text.

@@ NcNavItem
Item of `NcBottomNav`: icon and label.

@@ NcSideNav
Side navigation for tablet and desktop. Expanded it shows icons and
labels; collapsed only icons, with the label in the tooltip.
The active item has the primary bar on the left.

@@ NcSideNav.expanded
Expanded (icons and labels) or collapsed (icons only).

@@ NcSideNav.onToggleExpanded
If set, shows the expand/collapse button.

@@ NcSideNav.header
At the top (e.g. NcBrandMark). Hidden when collapsed.

@@ NcSideNav.footer
At the bottom (e.g. the user's avatar).

@@ NcSideNav.expandedWidth
Width when expanded.

@@ NcSideNav.collapsedWidth
Width when collapsed.

@@ NcSideNavItem
Item of `NcSideNav`.

@@ NcSideNavItem.badge
Short text on the right (e.g. "3", "NEW").

@@ NcSideNavItem.section
If set, shows a group heading before this item.

@@ NcTabs
Horizontal tabs: condensed uppercase text, primary line under
the active tab. With many tabs it scrolls horizontally.

@@ NcTabs.tabs
Tab labels.

@@ NcTabs.expand
If true the tabs share the available width.

@@ NcBreadcrumbs
Breadcrumb trail: previous steps are links, the last one is the current page.
Wraps when there is no room.

@@ NcBreadcrumb
Step of `NcBreadcrumbs`.

@@ NcPagination
Pagination: arrows, page numbers with "…" and a solid current page.
With `compact` it shows only "Page X of Y" between the arrows.

@@ NcPagination.page
Current page, from 1.

@@ NcPagination.siblings
How many pages to show on each side of the current one.

@@ NcPopoverMenu
Context menu that opens below `anchor` when tapped. Panel with a pink bar
on top; it closes when an item is chosen, on a tap outside or with Esc.

@@ NcPopoverMenu.anchor
The widget that opens the menu (e.g. an NcIconButton with an empty onPressed).

@@ NcPopoverMenu.width
Width of the menu.

@@ NcPopoverMenu.alignRight
Aligns the menu's right edge with the anchor's.

@@ NcMenuItem
Item of `NcPopoverMenu`.

@@ NcMenuItem.destructive
Shows the item in red (e.g. "Delete").

@@ NcDialog
Dialog: panel with an accent bar, condensed title, message and actions.
Usually opened with `showNcDialog` or `showNcConfirm`.

@@ NcDialog.content
Free content below the message (e.g. a calendar, a form).

@@ NcDialog.actions
Buttons at the bottom; stacked full width.

@@ NcDialog.maxWidth
Maximum width of the dialog.

@@ showNcDialog
Opens an `NcDialog` with a fade and a slight zoom.

@@ showNcConfirm
Yes/no confirmation. Returns `true` if the user confirms.

@@ showNcBottomSheet
Panel that slides up from the bottom, with a handle and an optional title.

@@ NcNotification
Notification in "in-game smartphone" style: app icon, sender, message.

@@ NcNotification.accentTop
Coloured bar at the top, as in NcCard.

@@ NcNotification.accentColor
Colour of the bar; defaults to the theme primary.

@@ NcToast
Shows an `NcNotification` that slides down from the top and closes by itself.

@@ NcTooltip
Hint on hover (or long press), in the system style:
dark panel with a primary border and light text.

@@ NcAlert
In-page alert: coloured bar on the left, icon, title,
message, optional action and close button.

@@ NcAlert.type
Type: info, success, warning, danger (colour and icon).

@@ NcAlert.onClose
If set, shows the X to close.

@@ NcProgressBar
Flat progress bar. With `value` null it is indeterminate
(a sliding block).

@@ NcSpinner
Loading indicator: three diamonds pulsing in sequence.

@@ NcSkeleton
Loading placeholder with a sliding highlight.
`width` null = all the available width.

@@ NcSkeletonTile
Ready-made skeleton for a list row: square + two lines of text.

@@ NcSkeletonTile.avatarSize
Side of the square on the left.

@@ NcEmptyState
Empty state: graphic mark, condensed title, explanation and action.

@@ NcEmptyState.icon
Without an icon it shows the brand's gold diamond.

@@ NcStatTile
Stat tile: label, big condensed number, change.

@@ NcStatTile.value
Already formatted (e.g. "$1,250,000", "47", "12h 30m").

@@ NcStatTile.delta
Change: positive ▲ green, negative ▼ red.

@@ NcStatTile.deltaSuffix
Unit of the change (e.g. "%", "" for absolute values).

@@ NcStatTile.caption
Small text next to the change (e.g. "this week").

@@ NcStatTile.valueColor
Colour of the number; defaults to light text.

@@ NcStatTile.invertDelta
For metrics where going down is good (e.g. alert level).

@@ NcTable
Simple table: condensed header, rows with dividers and hover.
Cells can be strings or widgets.

@@ NcTable.highlightRow
Index of the row to highlight (e.g. "you").

@@ NcTableColumn
Column of `NcTable`.

@@ NcTableColumn.numeric
Right-aligned (numbers, prices).

@@ NcTableColumn.width
Fixed width; takes precedence over `flex`.

@@ NcLeaderboard
Container for a list of `NcLeaderboardRow` with dividers.

@@ NcLeaderboardRow
Leaderboard row: rank, avatar, name, subtitle, score.
The top three have a coloured rank (gold, silver, bronze).

@@ NcLeaderboardRow.score
Already formatted (e.g. "12,450", "$3.2M").

@@ NcLeaderboardRow.isMe
Highlights the user's own row.

@@ NcLeaderboardRow.trend
Positions gained (+) or lost (−) since last time.

@@ NcTimeline
Vertical sequence of steps joined by a line. Each step's mark is a
diamond: solid when done, outlined and pulsing when in progress.

@@ NcTimelineStep
Step of `NcTimeline`.

@@ NcTimelineStep.status
Step status: done, active, pending, failed.

@@ NcChecklist
List of objectives with progress. Optional objectives do not
count toward the total.

@@ NcChecklist.onToggle
If set, objectives can be ticked by hand.

@@ NcChecklistItem
Objective of `NcChecklist`.

@@ NcChecklistItem.done
Objective completed (ticked and struck through).

@@ NcChecklistItem.optional
Optional: does not count toward the total.

@@ NcChecklistItem.detail
Text on the right, e.g. "2/3" or "+$500".

@@ NcCarousel
Scrolls between panels: arrows on the sides, diamond indicator below,
optional autoplay (paused while the mouse is over it).

@@ NcCarousel.children
Panels to scroll through.

@@ NcCarousel.viewportFraction
< 1 shows part of the neighbouring panels (e.g. 0.85).

@@ NcCarousel.autoPlay
Autoplay interval; null = off.

@@ NcCarousel.loop
After the last panel it goes back to the first (and vice versa).

@@ NcCarousel.showArrows
Shows the arrows on the sides.

@@ NcCarousel.onPageChanged
Called with the index of the visible panel.

@@ NcStatBar
HUD-style segmented bar (health, armour, stamina, progress...).

@@ NcStatBar.value
Value between 0 and 1.

@@ NcHeatLevel
Star indicator of the "alert level" (0..max). Active stars pulse.

@@ NcMoneyCounter
Animated money counter that "rolls" to the new value.

@@ *.accentColor
Colour of the top bar; defaults to the theme primary.

@@ *.accentTop
Coloured bar at the top.

@@ *.actionLabel
Text of the action button.

@@ *.actions
Buttons or actions.

@@ *.amount
Amount.

@@ *.app
Name of the sending app. Defaults to `NcStrings.notificationApp`.

@@ *.autofocus
Takes focus as soon as it appears.

@@ *.autovalidateMode
When to validate automatically (see `AutovalidateMode`).

@@ *.blur
Strength of the background blur (0 = none).

@@ *.bodyFamily
Font family for body text, registered in the app's pubspec.

@@ *.bodyFont
Applies a font to body text. Takes precedence over `bodyFamily`.

@@ *.borderRadius
Corner radius.

@@ *.boxSize
Height of the boxes (they shrink if space runs short).

@@ *.builder
Builds the content.

@@ *.cancelLabel
Text of the cancel button. Defaults to `NcStrings.cancel`.

@@ *.child
Content.

@@ *.color
Main colour; defaults to the theme.

@@ *.columns
Columns.

@@ *.compact
More compact version.

@@ *.confirmLabel
Text of the confirm button. Defaults to `NcStrings.confirm`.

@@ *.context
`BuildContext` to open the overlay from.

@@ *.controller
Text controller, if you want to read or change the text from outside.

@@ *.currency
Currency symbol.

@@ *.currentIndex
Index of the active item.

@@ *.d
Date to format.

@@ *.description
Secondary text under the label.

@@ *.destructive
Destructive action: red bar and confirm button.

@@ *.dismissible
Closes when tapping outside.

@@ *.displayFamily
Font family for titles and buttons, registered in the app's pubspec.

@@ *.displayFont
Applies a font to titles, e.g. `(s) => GoogleFonts.barlowCondensed(textStyle: s)`. Takes precedence over `displayFamily`.

@@ *.duration
Duration.

@@ *.elevated
Soft dark shadow under the panel.

@@ *.errorText
Error message: when set, the control turns red.

@@ *.expand
Takes all the available width.

@@ *.firstDate
First selectable date.

@@ *.flex
Weight of the column in the width.

@@ *.format
Converts the value to text.

@@ *.glow
Coloured halo (visible only with `NcTheme.glowIntensity` > 0).

@@ *.gradient
Gradient; defaults to the theme's.

@@ *.gradientBorder
Border with the theme gradient.

@@ *.height
Height.

@@ *.helperText
Help text under the control.

@@ *.hint
Placeholder text when the field is empty. Defaults from `NcStrings` where applicable.

@@ *.icon
Icon.

@@ *.image
Image (asset, network, memory…).

@@ *.images
Images already uploaded.

@@ *.initialDate
Date selected when it opens.

@@ *.initialValue
Initial value (and value restored by `reset`).

@@ *.initials
Initials shown when there is no image.

@@ *.intensity
Strength of the halo; ≤ 0 draws nothing.

@@ *.isRequired
If `true` an empty field is an error; the message is `NcStrings.requiredField`.

@@ *.items
Items to show.

@@ *.keyboardType
Keyboard type on mobile.

@@ *.kicker
Small label above the title.

@@ *.label
Label text.

@@ *.lastDate
Last selectable date.

@@ *.leading
Widget on the left.

@@ *.length
Number of boxes.

@@ *.level
Current level.

@@ *.loading
Shows the spinner and disables the button.

@@ *.max
Maximum value.

@@ *.maxSuggestions
Maximum number of suggestions shown.

@@ *.message
Message text.

@@ *.min
Minimum value.

@@ *.name
Name.

@@ *.names
Month and day names. Defaults from `NcStrings`.

@@ *.obscure
Hides the text (passwords).

@@ *.onAction
Called when the action button is pressed.

@@ *.onChanged
Called when the user changes the value. `null` = disabled.

@@ *.onCompleted
Called when all boxes are filled.

@@ *.onPressed
Called when pressed. `null` = disabled.

@@ *.onRemove
Called with the index of the item to remove.

@@ *.onRowTap
Called with a row's index when it is tapped.

@@ *.onSaved
Called by `FormState.save()` with the current value.

@@ *.onSelected
Called with the index of the chosen item.

@@ *.onSubmitted
Called when the user confirms with Enter.

@@ *.onSuggestionSelected
Called when a suggestion is chosen.

@@ *.onTap
Called on tap.

@@ *.online
Shows the green "online" dot.

@@ *.options
Options, in display order.

@@ *.override
Replaces the whole `NcTheme` (colours, gradients, glow…).

@@ *.padding
Inner spacing.

@@ *.palms
Draws the palm trees.

@@ *.preferBelow
Prefers to appear below the element.

@@ *.rank
Position in the leaderboard (from 1).

@@ *.re
Regular expression the value must match.

@@ *.ring
Border around the avatar.

@@ *.rows
Rows: each row is a list of cells (`String` or `Widget`).

@@ *.scrollable
Tall content: the panel can take up almost the whole screen.

@@ *.segments
Number of segments.

@@ *.selected
Selected index or value.

@@ *.selectedIndex
Index of the active item.

@@ *.separator
Character between the options.

@@ *.shape
Shape: square or round.

@@ *.showPercent
Shows the percentage.

@@ *.showValue
Shows the value as a percentage.

@@ *.size
Size in logical pixels.

@@ *.solid
Solid fill instead of translucent.

@@ *.spans
Pieces of text: plain (`NcSpan`) or links (`NcSpan.link`).

@@ *.step
Increment of each press.

@@ *.steps
Steps to show.

@@ *.strings
Widget texts for the whole app (see `NcStrings`).

@@ *.style
Text style; defaults to the theme.

@@ *.subtitle
Subtitle.

@@ *.suggestions
Suggestions offered while typing.

@@ *.tags
Current tags.

@@ *.text
Text.

@@ *.textAlign
Text alignment.

@@ *.time
Time shown top right. Defaults to `NcStrings.notificationNow`.

@@ *.title
Title.

@@ *.tooltip
Text shown on hover and read by screen readers.

@@ *.totalPages
Total number of pages.

@@ *.trailing
Widget on the right.

@@ *.underline
Always underlined (not only on hover).

@@ *.validator
Returns an error message, or `null` if the value is valid.

@@ *.validators
Validators to apply in order; the first error wins.

@@ *.value
Current value.

@@ *.variant
Visual variant.

@@ *.width
Width.
