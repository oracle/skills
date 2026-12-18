# APEX Utility CSS catalog

Choose the file whose properties match the intent. Source identity and integrity hashes are in [manifest.json](manifest.json).

Utility row `class|aliases|CSS|description|responsive|tier|status|APEX use|extended variants`

Each bullet is one record.

Token row `label|variable|default`

Lists use commas. `\|` represents a literal pipe and `\\` a literal backslash. Trailing empty fields are omitted.
An empty utility status means `Active`. Empty APEX use inherits the category default when listed.

The stock framework uses `util-base.css`, and Universal Theme adds `util-responsive.css`. Listed extended variants require `util-responsive-extended.css`. Numeric tokens have fallbacks. Semantic colors come from the theme or `util-default-tokens.css`.

## Utility classes

### accessibility

Default APEX use | Accessible text and visual-hiding helpers.

- [accessibility](utilities/accessibility.md) · position

### background

Default APEX use | Extended utility surface for specialized layouts.

- [background](utilities/background.md) · background, background-color, background-position, background-repeat, background-size

### border

Default APEX use | Region, card, input, and table boundary styling.

- [border](utilities/border.md) · border-block-end-width, border-block-start-width, border-block-width, border-end-end-radius, border-end-start-radius, border-inline-end-width, border-inline-start-width, border-inline-width, border-radius, border-start-end-radius, border-start-start-radius, border-style, border-width, corner-shape

### color

Default APEX use | Semantic APEX surfaces, text, icons, borders, and state colors.

- [color-1](utilities/color-1.md) · background-color
- [color-2](utilities/color-2.md) · border-color
- [color-3](utilities/color-3.md) · color

### display

Default APEX use | Common APEX region and item display modes.

- [display](utilities/display.md) · display

### effects

Default APEX use | Extended utility surface for specialized layouts.

- [effects](utilities/effects.md) · box-shadow, filter, opacity, transition-property

### flex

Default APEX use | Toolbar, form-row, navigation, and card layout composition.

- [flex](utilities/flex.md) · align-content, align-items, align-self, flex, flex-basis, flex-direction, flex-grow, flex-shrink, flex-wrap, justify-content, order

### gap

Default APEX use | Tokenized spacing between repeated APEX UI elements.

- [gap](utilities/gap.md) · column-gap, gap, row-gap

### grid

Default APEX use | Responsive report, dashboard, and page-region layouts.

- [grid](utilities/grid.md) · grid-auto-columns, grid-auto-flow, grid-auto-rows, grid-column, grid-column-end, grid-column-start, grid-row, grid-row-end, grid-row-start, grid-template-columns, grid-template-rows, place-content, place-items, place-self

### interactivity

Default APEX use | Pointer, selection, resize, and interaction affordances.

- [interactivity](utilities/interactivity.md) · appearance, cursor, pointer-events, resize, touch-action, user-select

### layout

Default APEX use | Inline and table-cell alignment helpers.

- [layout](utilities/layout.md) · container-type, vertical-align, visibility

### list

Default APEX use | Extended utility surface for specialized layouts.

- [list](utilities/list.md) · list-style, list-style-image, list-style-position, list-style-type

### margin

Default APEX use | Extended utility surface for specialized layouts.

- [margin-1](utilities/margin-1.md) · margin
- [margin-2](utilities/margin-2.md) · margin-block
- [margin-3](utilities/margin-3.md) · margin-block-end
- [margin-4](utilities/margin-4.md) · margin-block-start
- [margin-5](utilities/margin-5.md) · margin-inline
- [margin-6](utilities/margin-6.md) · margin-inline-end
- [margin-7](utilities/margin-7.md) · margin-inline-start

### media

Default APEX use | Responsive image and SVG behavior.

- [media](utilities/media.md) · fill, object-fit, object-position

### outline

Default APEX use | Keyboard focus and accessible outline treatment.

- [outline](utilities/outline.md) · outline-offset, outline-style, outline-width

### overflow

Default APEX use | Report, region, and code-preview overflow behavior.

- [overflow](utilities/overflow.md) · overflow, overflow-x, overflow-y, scroll-behavior, text-overflow

### padding

Default APEX use | Extended utility surface for specialized layouts.

- [padding-1](utilities/padding-1.md) · padding
- [padding-2](utilities/padding-2.md) · padding-block
- [padding-3](utilities/padding-3.md) · padding-block-end
- [padding-4](utilities/padding-4.md) · padding-block-start
- [padding-5](utilities/padding-5.md) · padding-inline
- [padding-6](utilities/padding-6.md) · padding-inline-end
- [padding-7](utilities/padding-7.md) · padding-inline-start

### positioning

Default APEX use | Region overlays, sticky bars, and anchored controls.

- [positioning](utilities/positioning.md) · inset, inset-block, inset-block-end, inset-block-start, inset-inline, inset-inline-end, inset-inline-start, position

### scrolling

Default APEX use | Scrollable reports and guided horizontal content.

- [scrolling](utilities/scrolling.md) · overscroll-behavior, overscroll-behavior-x, overscroll-behavior-y, scroll-snap-align, scroll-snap-stop, scroll-snap-type, scrollbar-width

### sizing

Default APEX use | APEX region, form, and dashboard sizing.

- [sizing-1](utilities/sizing-1.md) · aspect-ratio, block-size
- [sizing-2](utilities/sizing-2.md) · block-size, inline-size
- [sizing-3](utilities/sizing-3.md) · inline-size
- [sizing-4](utilities/sizing-4.md) · max-block-size, max-inline-size
- [sizing-5](utilities/sizing-5.md) · max-inline-size, min-block-size, min-inline-size
- [sizing-6](utilities/sizing-6.md) · min-inline-size
- [sizing-7](utilities/sizing-7.md) · min-inline-size

### tables

Default APEX use | Report/table layout helpers.

- [tables](utilities/tables.md) · border-collapse, border-spacing, table-layout

### typography

Default APEX use | Business-app text scale, weight, and wrapping.

- [typography](utilities/typography.md) · display, font-family, font-size, font-style, font-weight, hyphens, line-height, overflow, overflow-wrap, text-align, text-decoration, text-decoration-line, text-transform, white-space, word-break

### visibility

Default APEX use | Responsive visibility and conditional paint control.

- [visibility](utilities/visibility.md) · visibility

### z-index

Default APEX use | Layering for menus, overlays, and sticky UI.

- [z-index](utilities/z-index.md) · z-index

## Token defaults

- [tokens-1](tokens/tokens-1.md) · base, blur, border, border-card, border-default, border-disabled, border-error, border-focus, border-input, border-inverse-default, border-inverse-strong, border-inverse-subtle, border-region, border-selected, border-strong, border-subtle, breakpoints, color, divider-default, divider-inverse-default, divider-inverse-strong, divider-inverse-subtle, divider-strong, divider-subtle, duration, easing, font-family, font-size, font-weight, fractions, icon-disabled, icon-inverse-disabled, icon-inverse-link, icon-inverse-muted, icon-inverse-primary, icon-inverse-secondary, icon-link, icon-muted, icon-primary, icon-secondary, line-clamp, line-height, overlay-active, overlay-hover, overlay-scrim, overlay-selected, page-background, page-background-canvas, page-background-standard, radius, shadow
- [tokens-2](tokens/tokens-2.md) · size, spacing, state-danger-background-low, state-danger-background-strong, state-danger-background-subtle, state-danger-border, state-danger-icon, state-danger-text, state-info-background-low, state-info-background-strong, state-info-background-subtle, state-info-border, state-info-icon, state-info-text, state-neutral-background-low, state-neutral-background-strong, state-neutral-background-subtle, state-neutral-border, state-neutral-icon, state-neutral-text, state-success-background-low, state-success-background-strong, state-success-background-subtle, state-success-border, state-success-icon, state-success-text, state-warning-background-low, state-warning-background-strong, state-warning-background-subtle, state-warning-border, state-warning-icon, state-warning-text, surface-alt, surface-base, surface-canvas, surface-card, surface-dialog, surface-editor, surface-field, surface-footer, surface-header, surface-overlay, surface-popup, surface-raised, surface-region, surface-scaffold, surface-sidebar, surface-subtle, surface-sunken, surface-toolbar-global, surface-toolbar-local, text-body, text-caption, text-disabled, text-heading, text-inverse-disabled, text-inverse-link, text-inverse-link-active, text-inverse-link-hover, text-inverse-muted, text-inverse-placeholder, text-inverse-primary, text-inverse-secondary, text-label, text-link, text-link-active, text-link-hover, text-muted, text-placeholder, text-primary, text-secondary
