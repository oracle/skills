# Universal Theme 26.1, 26.2 template options and slots

Choose the template first. Global options apply to its template type; template options apply only to the selected template. A named group has indented options: select at most one across global and template options in the same group; if none is selected, the template's default behavior applies. Options listed directly are independent and can be combined.

Option row: `templateOptions` value — display name; help. A value is the option's CSS class string; keep multiple classes in one array entry. Put each selected option in a separate entry. Default markers (such as `#DEFAULT#`) and escaping depend on the release; consult its inventory.

Slot row: `layout.slot` value — name; supported child types; description. `-` means unspecified; verify child support with the matching inventory and compiler. Custom themes and plugins may differ.

APEXLang: put `templateOptions` in the same group as the selected template. Page and region template slots go in the child region, item or button's `layout.slot`. Check component applicability and default values in the release-matched inventory.

Templates without their own options or slots are listed without a detail link when global options apply.

If template options cannot express a refinement, use [APEX Utility CSS](../../../../apex-utility-css/SKILL.md).

## Template types

### Button

#### Templates (`appearance.buttonTemplate`)

- [`@/icon`](button/icon.md) — Icon
- [`@/text-with-icon`](button/text-with-icon.md) — Text with Icon
- `@/text` — Text

#### Global options

- Size — Sets the size of the button.
  - `t-Button--tiny` — Tiny; A very small button.;
  - `t-Button--small` — Small; A small button.;
  - `t-Button--large` — Large; A large button.;
- Type
  - `t-Button--primary` — Primary; -;
  - `t-Button--warning` — Warning; -;
  - `t-Button--danger` — Danger; -;
  - `t-Button--success` — Success; -;
- Style — Sets the style of the button. Use the "Simple" option for secondary actions or sets of buttons. Use the "Remove UI Decoration" option to make the button appear as text.
  - `t-Button--simple` — Simple; -;
  - `t-Button--noUI` — Remove UI Decoration; -;
  - `t-Button--link` — Display as Link; This option makes the button appear as a text link.;
- Button Set — Enables you to group many buttons together into a pill. You can use this option to specify where the button is within this set. Set the option to Default if this button is not part of a button set.
  - `t-Button--pillStart` — First Button; Use this for the start of a pill button.;
  - `t-Button--pill` — Inner Button; -;
  - `t-Button--pillEnd` — Last Button; -;
- Width — Sets the width of the button.
  - `t-Button--stretch` — Stretch; Stretches button to fill container;
- Spacing Left — Controls the spacing to the left of the button.
  - `t-Button--noLeft` — None; -;
  - `t-Button--padLeft` — Small; -;
  - `t-Button--gapLeft` — Large; -;
- Spacing Right — Controls the spacing to the right of the button.
  - `t-Button--noRight` — None; -;
  - `t-Button--padRight` — Small; -;
  - `t-Button--gapRight` — Large; -;
- Spacing Top — Controls the spacing to the top of the button.
  - `t-Button--noTop` — None; -;
  - `t-Button--padTop` — Small; -;
  - `t-Button--gapTop` — Large; -;
- Spacing Bottom — Controls the spacing to the bottom of the button.
  - `t-Button--noBottom` — None; -;
  - `t-Button--padBottom` — Small; -;
  - `t-Button--gapBottom` — Large; -;

### Classic report

#### Templates (`componentAppearance.template`)

- `@/alerts` — Alerts
- [`@/badge-list`](report/badge-list.md) — Badge List
- [`@/cards`](report/cards.md) — Cards
- [`@/comments`](report/comments.md) — Comments
- [`@/content-row`](report/content-row.md) — Content Row
- [`@/contextual-info`](report/contextual-info.md) — Contextual Info
- [`@/media-list`](report/media-list.md) — Media List
- `@/search-results` — Search Results
- [`@/standard`](report/standard.md) — Standard
- [`@/timeline`](report/timeline.md) — Timeline
- [`@/value-attribute-pairs-column`](report/value-attribute-pairs-column.md) — Value Attribute Pairs - Column
- [`@/value-attribute-pairs-row`](report/value-attribute-pairs-row.md) — Value Attribute Pairs - Row

#### Global options

- Pagination Display — Controls the display of pagination for this region.
  - `t-Report--hideNoPagination` — Hide when all rows displayed; This option will hide the pagination when all rows are displayed.;

### Form item

#### Templates (`appearance.template`)

- `@/hidden` — Hidden
- `@/optional-above` — Optional - Above
- `@/optional-floating` — Optional - Floating
- `@/optional` — Optional
- [`@/required-above`](item/required-above.md) — Required - Above
- [`@/required-floating`](item/required-floating.md) — Required - Floating
- [`@/required`](item/required.md) — Required

#### Global options

- `js-hidePasswordVisibility` — Hide Password Visibility; This option hides the password visibility toggle button for the password item type.;
- `t-Form-fieldContainer--stretchInputs` — Stretch Form Item; Stretches the form item to fill its container.;
- Size
  - `t-Form-fieldContainer--large` — Large; -;
  - `t-Form-fieldContainer--xlarge` — X Large; -;
- Item Pre Text — Adjust the display of the Item Pre Text
  - `t-Form-fieldContainer--preTextBlock` — Display as Block; Displays the Item Pre Text in a block style immediately before the item.;
- Item Post Text — Adjust the display of the Item Post Text
  - `t-Form-fieldContainer--postTextBlock` — Display as Block; Displays the Item Post Text in a block style immediately after the item.;
- Top Margin — Set the top margin for this field.
  - `margin-top-none` — None; Removes the top margin for this field.;
  - `margin-top-sm` — Small; Adds a small top margin for this field.;
  - `margin-top-md` — Medium; Adds a medium top margin for this field.;
  - `margin-top-lg` — Large; Adds a large top margin for this field.;
- Bottom Margin — Set the bottom margin for this field.
  - `margin-bottom-none` — None; Removes the bottom margin for this field.;
  - `margin-bottom-sm` — Small; Adds a small bottom margin for this field.;
  - `margin-bottom-md` — Medium; Adds a medium bottom margin for this field.;
  - `margin-bottom-lg` — Large; Adds a large bottom margin for this field.;
- Left Margin — Set the left margin for this field.
  - `margin-left-none` — None; Removes the left margin for this field.;
  - `margin-left-sm` — Small; Adds a small left margin for this field.;
  - `margin-left-md` — Medium; Adds a medium left margin for this field.;
  - `margin-left-lg` — Large; Adds a large left margin for this field.;
- Right Margin — Set the right margin for this field.
  - `margin-right-none` — None; Removes the right margin for this field.;
  - `margin-right-sm` — Small; Adds a small right margin for this field.;
  - `margin-right-md` — Medium; Adds a medium right margin for this field.;
  - `margin-right-lg` — Large; Adds a large right margin for this field.;
- Item Group Display — Determines the display style for radio and check box items.
  - `t-Form-fieldContainer--radioButtonGroup` — Display as Pill Button; Displays the radio buttons to look like a button set / pill button.  Note that the the radio buttons must all be in the same row for this option to work.;
- Item Spacing — Sets the padding around the item.
  - `t-Form-fieldContainer--slimPadding` — Slim; Reduces item spacing.;
  - `t-Form-fieldContainer--noPadding` — None; Removes item spacing.;
- Display Text Style — Determines the display style for Display Only & Read Only display items.
  - `t-Form-fieldContainer--boldDisplay` — Bold; -;
  - `t-Form-fieldContainer--normalDisplay` — Normal; -;

### List

#### Templates

APEXLang: region `componentAppearance.listTemplate`; app `navigationMenu.listTemplate` or `navigationBar.listTemplate`; page `navigationMenu.listTemplate`.

- [`@/badge-list`](list/badge-list.md) — Badge List
- [`@/cards`](list/cards.md) — Cards
- [`@/links-list`](list/links-list.md) — Links List
- [`@/media-list`](list/media-list.md) — Media List
- [`@/menu-bar`](list/menu-bar.md) — Menu Bar
- [`@/menu-popup`](list/menu-popup.md) — Menu Popup
- [`@/navigation-bar`](list/navigation-bar.md) — Navigation Bar
- [`@/side-navigation-menu`](list/side-navigation-menu.md) — Side Navigation Menu
- [`@/tabs`](list/tabs.md) — Tabs
- [`@/top-navigation-mega-menu`](list/top-navigation-mega-menu.md) — Top Navigation Mega Menu
- [`@/top-navigation-menu`](list/top-navigation-menu.md) — Top Navigation Menu
- [`@/top-navigation-tabs`](list/top-navigation-tabs.md) — Top Navigation Tabs
- [`@/wizard-progress`](list/wizard-progress.md) — Wizard Progress

### Page

#### Templates

APEXLang: page `appearance.pageTemplate` or `appearance.dialogTemplate`.

- [`@/blank`](page/blank.md) — Blank
- [`@/drawer`](page/drawer.md) — Drawer
- [`@/left-and-right-side-columns`](page/left-and-right-side-columns.md) — Left and Right Side Columns
- [`@/left-side-column`](page/left-side-column.md) — Left Side Column
- [`@/login`](page/login.md) — Login
- [`@/marquee`](page/marquee.md) — Marquee
- [`@/minimal-no-navigation`](page/minimal-no-navigation.md) — Minimal (No Navigation)
- [`@/modal-dialog`](page/modal-dialog.md) — Modal Dialog
- [`@/right-side-column`](page/right-side-column.md) — Right Side Column
- [`@/standard`](page/standard.md) — Standard
- [`@/wizard-modal-dialog`](page/wizard-modal-dialog.md) — Wizard Modal Dialog

#### Global options

- `t-DeferredRendering` — Deferred Page Rendering; Defer page rendering until all page components have finished loading.;
- Content Padding — Sets the Content Body padding for the page.
  - `t-PageBody--noContentPadding` — Remove Padding; Removes padding from the content region.;
- Content Vertical Alignment — Sets the Vertical Alignment for the Body of the Page
  - `t-PageBody--verticalTop` — Top; Sets the vertical alignment of the page body to top.;
  - `t-PageBody--verticalMiddle` — Middle; Sets the vertical alignment of the page body to middle.;
  - `t-PageBody--verticalBottom` — Bottom; Sets the vertical alignment of the page body to bottom.;

### Region

#### Templates (`appearance.template`)

- [`@/alert`](region/alert.md) — Alert
- [`@/blank-with-attributes-no-grid`](region/blank-with-attributes-no-grid.md) — Blank with Attributes (No Grid)
- [`@/blank-with-attributes`](region/blank-with-attributes.md) — Blank with Attributes
- [`@/buttons-container`](region/buttons-container.md) — Buttons Container
- [`@/cards-container`](region/cards-container.md) — Cards Container
- [`@/carousel-container`](region/carousel-container.md) — Carousel Container
- [`@/collapsible`](region/collapsible.md) — Collapsible
- [`@/content-block`](region/content-block.md) — Content Block
- [`@/hero`](region/hero.md) — Hero
- [`@/image`](region/image.md) — Image
- [`@/inline-dialog`](region/inline-dialog.md) — Inline Dialog
- [`@/inline-drawer`](region/inline-drawer.md) — Inline Drawer
- [`@/inline-popup`](region/inline-popup.md) — Inline Popup
- [`@/interactive-report`](region/interactive-report.md) — Interactive Report
- [`@/item-container`](region/item-container.md) — Item Container
- [`@/login`](region/login.md) — Login
- [`@/search-results-container`](region/search-results-container.md) — Search Results Container
- [`@/standard`](region/standard.md) — Standard
- [`@/tabs-container`](region/tabs-container.md) — Tabs Container
- [`@/title-bar`](region/title-bar.md) — Title Bar
- [`@/wizard-container`](region/wizard-container.md) — Wizard Container

#### Global options

- Heading Level
  - `js-headingLevel-1` — H1; H1;
  - `js-headingLevel-2` — H2; H2;
  - `js-headingLevel-3` — H3; H3;
  - `js-headingLevel-4` — H4; H4;
  - `js-headingLevel-5` — H5; H5;
  - `js-headingLevel-6` — H6; H6;
- Item Spacing — Sets the padding around items within this region.
  - `t-Form--standardPadding` — Standard; Uses the standard spacing between items.;
  - `t-Form--slimPadding` — Slim; Reduces form item spacing.;
  - `t-Form--noPadding` — None; Removes spacing between items.;
- Item Size — Sets the size of the form items within this region.
  - `t-Form--large` — Large; -;
  - `t-Form--xlarge` — X Large; -;
- Item Width — Sets the width of the form items within this region.
  - `t-Form--stretchInputs` — Stretch Form Fields; -;
- Label Alignment — Set the label text alignment for items within this region.
  - `t-Form--leftLabels` — Left; Align form labels to left.;
- Label Position — Sets the position of the label relative to the form item.
  - `t-Form--labelsAbove` — Show Form Labels Above; Show form labels above input fields.;
- Sort Order Alignment — Sets the alignment of the sort order item.
  - `t-Region-orderBy--center` — Center; -;
  - `t-Region-orderBy--end` — End; -;
- Top Margin — Set the top margin for this region.
  - `margin-top-none` — None; Removes the top margin for this region.;
  - `margin-top-sm` — Small; Adds a small top margin to the region.;
  - `margin-top-md` — Medium; Adds a medium top margin to the region.;
  - `margin-top-lg` — Large; Adds a large top margin to the region.;
- Bottom Margin — Set the bottom margin for this region.
  - `margin-bottom-none` — None; Removes the bottom margin for this region.;
  - `margin-bottom-sm` — Small; Adds a small bottom margin to the region.;
  - `margin-bottom-md` — Medium; Adds a medium bottom margin to the region.;
  - `margin-bottom-lg` — Large; Adds a large bottom margin to the region.;
- Left Margin — Set the left margin for this region.
  - `margin-left-none` — None; Removes the left margin from the region.;
  - `margin-left-sm` — Small; Adds a small left margin to the region.;
  - `margin-left-md` — Medium; Adds a medium right margin to the region.;
  - `margin-left-lg` — Large; Adds a large right margin to the region.;
- Right Margin — Set the right margin for this region.
  - `margin-right-none` — None; Removes the right margin from the region.;
  - `margin-right-sm` — Small; Adds a small right margin to the region.;
  - `margin-right-md` — Medium; Adds a medium right margin to the region.;
  - `margin-right-lg` — Large; Adds a large right margin to the region.;
