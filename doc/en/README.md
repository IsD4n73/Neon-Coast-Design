# Neon Coast UI · Widget documentation

[Versione italiana](../README.md)

One page per widget: what it is for, an example, parameters (read from the code), behaviour and the texts it uses.
For tokens, theme and external texts see the [package README](../../README.en.md).

## System

| Widget | Description |
|---|---|
| [`NcThemeData`](widgets/nc_theme_data.md) | Builds a complete Material 3 `ThemeData` in the Neon Coast style. |
| [`NcStringsScope`](widgets/nc_strings_scope.md) | Replaces the texts for the whole subtree. Includes `NcStrings`. |
| [`NcShadows`](widgets/nc_shadows.md) | System shadows: soft for panels, lift for hover, glow for the neon halo. |

## Text and brand

| Widget | Description |
|---|---|
| [`NcSectionTitle`](widgets/nc_section_title.md) | Section title: kicker with the diamond and a condensed uppercase title. |
| [`NcGradientText`](widgets/nc_gradient_text.md) | Text filled with a gradient (the theme's sunset by default). |
| [`NcBrandMark`](widgets/nc_brand_mark.md) | Brand mark / kicker: gold diamond + uppercase label in the primary colour. Includes `NcDiamond`. |
| [`NcDividerText`](widgets/nc_divider_text.md) | Horizontal divider with a label in the middle (e.g. |
| [`NcRichText`](widgets/nc_rich_text.md) | Small paragraph with underlined inline links (e.g. Includes `NcSpan`. |
| [`NcLink`](widgets/nc_link.md) | Standalone text link (e.g. |
| [`NcTextToggle`](widgets/nc_text_toggle.md) | Text selector between a few options: "Phone / Email". |

## Buttons and actions

| Widget | Description |
|---|---|
| [`NcButton`](widgets/nc_button.md) | Flat, square button with condensed uppercase text. |
| [`NcIconButton`](widgets/nc_icon_button.md) | Square icon-only button, for bars and toolbars. |
| [`NcChip`](widgets/nc_chip.md) | Selectable chip for filters and categories. |
| [`NcBadge`](widgets/nc_badge.md) | Compact label (e.g. |

## Containers and content

| Widget | Description |
|---|---|
| [`NcCard`](widgets/nc_card.md) | Flat panel with a thin border. |
| [`NcMediaCard`](widgets/nc_media_card.md) | Card with a full-bleed image and text overlaid at the bottom (vehicles, properties, places). |
| [`NcListTile`](widgets/nc_list_tile.md) | Settings row: icon, title, subtitle, control on the right. |
| [`NcAvatar`](widgets/nc_avatar.md) | Square (default) or round avatar, with optional border and "online" indicator. |
| [`NcAccordion`](widgets/nc_accordion.md) | Sections that open and close. Includes `NcAccordionItem`. |
| [`NcSunsetBackground`](widgets/nc_sunset_background.md) | Illustrated background: sunset sky, striped retro sun, ocean with reflections and palm silhouettes. |

## Forms

| Widget | Description |
|---|---|
| [`NcTextField`](widgets/nc_text_field.md) | Square text field: dark background, border turns primary on focus, helper or error text below. |
| [`NcSearchField`](widgets/nc_search_field.md) | Search field: magnifier icon, clear button and, if provided, filtered suggestions in a dropdown below the field. |
| [`NcSelect`](widgets/nc_select.md) | Square dropdown menu. Includes `NcSelectItem`. |
| [`NcOtpField`](widgets/nc_otp_field.md) | Boxes for a confirmation code (OTP). |
| [`NcDateField`](widgets/nc_date_field.md) | Date field: looks like an input and opens `showNcDatePicker` when tapped. Includes `showNcDatePicker`, `ncFormatDate`. |
| [`NcCalendar`](widgets/nc_calendar.md) | Monthly calendar: week starts on Monday, chosen day filled with the primary, today outlined, days out of range dimmed and not selectable. Includes `NcDateNames`. |
| [`NcCheckbox`](widgets/nc_checkbox.md) | Square checkbox. |
| [`NcRadio`](widgets/nc_radio.md) | Exclusive choice. |
| [`NcSwitch`](widgets/nc_switch.md) | Square switch: primary track when on. |
| [`NcSlider`](widgets/nc_slider.md) | Square slider: flat track, primary fill, diamond handle. |
| [`NcStepper`](widgets/nc_stepper.md) | Quantity with − and +: three square blocks side by side. |
| [`NcSegmented`](widgets/nc_segmented.md) | Choice between 2–4 options: a solid primary block slides under the active option. |
| [`NcRatingInput`](widgets/nc_rating_input.md) | Interactive star rating: hover preview, arrow keys, tap the chosen star again to clear. |
| [`NcTagInput`](widgets/nc_tag_input.md) | Field for multiple tags: Enter or comma adds, Backspace on the empty field removes the last one. |
| [`NcImageUpload`](widgets/nc_image_upload.md) | Dependency-free image upload: the widget shows previews and states, while your app picks the file in `onAdd` (with image_picker, file_picker, the camera…). |

## Form fields

| Widget | Description |
|---|---|
| [`NcTextFormField`](widgets/nc_text_form_field.md) | `NcTextField` inside a `Form`: validation, `onSaved`, `reset`. Includes `NcValidators`. |
| [`NcSelectFormField`](widgets/nc_select_form_field.md) | `NcSelect` inside a `Form`. |
| [`NcDateFormField`](widgets/nc_date_form_field.md) | `NcDateField` inside a `Form`. |
| [`NcCheckboxFormField`](widgets/nc_checkbox_form_field.md) | `NcCheckbox` inside a `Form`. |

## Navigation

| Widget | Description |
|---|---|
| [`NcAppBar`](widgets/nc_app_bar.md) | Top bar: automatic back arrow, title (or brand), actions. |
| [`NcBottomNav`](widgets/nc_bottom_nav.md) | Bottom navigation bar: dark panel, active item with the primary bar on top and condensed text. Includes `NcNavItem`. |
| [`NcSideNav`](widgets/nc_side_nav.md) | Side navigation for tablet and desktop. Includes `NcSideNavItem`. |
| [`NcTabs`](widgets/nc_tabs.md) | Horizontal tabs: condensed uppercase text, primary line under the active tab. |
| [`NcBreadcrumbs`](widgets/nc_breadcrumbs.md) | Breadcrumb trail: previous steps are links, the last one is the current page. Includes `NcBreadcrumb`. |
| [`NcPagination`](widgets/nc_pagination.md) | Pagination: arrows, page numbers with "…" and a solid current page. |
| [`NcPopoverMenu`](widgets/nc_popover_menu.md) | Context menu that opens below `anchor` when tapped. Includes `NcMenuItem`. |

## Overlays and feedback

| Widget | Description |
|---|---|
| [`NcDialog`](widgets/nc_dialog.md) | Dialog: panel with an accent bar, condensed title, message and actions. Includes `showNcDialog`, `showNcConfirm`. |
| [`showNcBottomSheet`](widgets/show_nc_bottom_sheet.md) | Panel that slides up from the bottom, with a handle and an optional title. |
| [`NcNotification`](widgets/nc_notification.md) | Notification in "in-game smartphone" style: app icon, sender, message. Includes `NcToast`. |
| [`NcTooltip`](widgets/nc_tooltip.md) | Hint on hover (or long press), in the system style: dark panel with a primary border and light text. |
| [`NcAlert`](widgets/nc_alert.md) | In-page alert: coloured bar on the left, icon, title, message, optional action and close button. |
| [`NcProgressBar`](widgets/nc_progress_bar.md) | Flat progress bar. |
| [`NcSpinner`](widgets/nc_spinner.md) | Loading indicator: three diamonds pulsing in sequence. |
| [`NcSkeleton`](widgets/nc_skeleton.md) | Loading placeholder with a sliding highlight. Includes `NcSkeletonTile`. |
| [`NcEmptyState`](widgets/nc_empty_state.md) | Empty state: graphic mark, condensed title, explanation and action. |

## Data

| Widget | Description |
|---|---|
| [`NcStatTile`](widgets/nc_stat_tile.md) | Stat tile: label, big condensed number, change. |
| [`NcTable`](widgets/nc_table.md) | Simple table: condensed header, rows with dividers and hover. Includes `NcTableColumn`. |
| [`NcLeaderboard`](widgets/nc_leaderboard.md) | Container for a list of `NcLeaderboardRow` with dividers. Includes `NcLeaderboardRow`. |
| [`NcTimeline`](widgets/nc_timeline.md) | Vertical sequence of steps joined by a line. Includes `NcTimelineStep`. |
| [`NcChecklist`](widgets/nc_checklist.md) | List of objectives with progress. Includes `NcChecklistItem`. |
| [`NcCarousel`](widgets/nc_carousel.md) | Scrolls between panels: arrows on the sides, diamond indicator below, optional autoplay (paused while the mouse is over it). |

## HUD

| Widget | Description |
|---|---|
| [`NcStatBar`](widgets/nc_stat_bar.md) | HUD-style segmented bar (health, armour, stamina, progress...). |
| [`NcHeatLevel`](widgets/nc_heat_level.md) | Star indicator of the "alert level" (0..max). |
| [`NcMoneyCounter`](widgets/nc_money_counter.md) | Animated money counter that "rolls" to the new value. |

---
_Regenerate with `dart run tool/docgen/bin/docgen.dart` from the package folder._
