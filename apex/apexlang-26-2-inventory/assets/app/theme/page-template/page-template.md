# pageTemplate

- componentType: `pageTemplate`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/themes/<name>/page-templates/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; The display name of this template.; Yes; —; —; maxLength=255; —;
- `templateClass` — `<STRING>`; —; No; —; `<enum:[login:"Login", noTabs:"No Tabs", noTabsWithSidebar:"No Tabs with Sidebar", oneLevelTabs:"One Level Tabs", oneLevelTabsWithSidebar:"One Level Tabs with Sidebar", popup:"Popup", printerFriendly:"Printer Friendly", twoLevelTabs:"Two Level Tabs", twoLevelTabsWithSidebar:"Two Level Tabs with Sidebar", custom1:"Custom 1", custom2:"Custom 2", custom3:"Custom 3", custom4:"Custom 4", custom5:"Custom 5", custom6:"Custom 6", custom7:"Custom 7", custom8:"Custom 8"]>`; —; —;

### templateOptions

- `preset` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;
- `default` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;

### page

- `type` — `<STRING>`; —; Yes; `normal`; `<enum:[dialog:"Dialog Page", normal:"Normal Page"]>`; —; —;
- `header` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html; —;
- `body` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html; —;
- `footer` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### javaScript

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;
- `functionAndGlobalVariableDeclaration` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; —;
- `executeWhenPageLoads` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; —;

### css

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;
- `inline` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=css; —;

### subtemplate

- `successMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `navigationBar` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `navigationBarEntry` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;
- `notification` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### layout

- `type` — `<STRING>`; —; Yes; `fixedNumberOfColumns`; `<enum:[htmlTable:"HTML Table", fixedNumberOfColumns:"Fixed Number of Columns", variableNumberOfColumns:"Variable Number of Columns"]>`; —; —;
- `maxColumns` — `<INTEGER>`; —; No; —; —; —; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `alwaysUseMaxColumns` — `<BOOLEAN>`; —; Yes; `false`; —; —; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]`;
- `hasColumnSpan` — `<BOOLEAN>`; —; Yes; `true`; —; —; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `alwaysRenderLayout` — `<BOOLEAN>`; —; Yes; `true`; —; —; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `emitEmptyLeadingColumns` — `<BOOLEAN>`; —; Yes; `true`; —; —; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `emitEmptyTrailingColumns` — `<BOOLEAN>`; —; Yes; `false`; —; —; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `defaultLabelColumnSpan` — `<INTEGER>`; —; No; —; —; —; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `firstColumnAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `lastColumnAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `regionTableAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `pageTemplate[layout.type] = htmlTable [explicit]`;
- `containerTemplate` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `rowTemplate` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `columnTemplate` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;
- `javaScriptDebugCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; `pageTemplate[layout.type] = fixedNumberOfColumns [explicit]` or `pageTemplate[layout.type] = variableNumberOfColumns [explicit]`;

### positions

- `breadcrumbPosition` — `<STRING>`; —; No; —; —; lovType=SLOTS; —;
- `sidebarPosition` — `<STRING>`; —; No; —; —; lovType=SLOTS; —;

### dialog

- `width` — `<STRING>`; —; No; —; —; maxLength=20; `pageTemplate[page.type] = dialog [explicit]`;
- `height` — `<STRING>`; —; No; —; —; maxLength=20; `pageTemplate[page.type] = dialog [explicit]`;
- `maxWidth` — `<STRING>`; —; No; —; —; maxLength=20; `pageTemplate[page.type] = dialog [explicit]`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `pageTemplate[page.type] = dialog [explicit]`;
- `allowEmbedInFrame` — `<STRING>`; —; No; —; `<enum:[modal:"Modal Dialog", nonModal:"Non-Modal Dialog"]>`; acceptsArray; `pageTemplate[page.type] = dialog [explicit]`;
- `initCode` — `<STRING>`; —; No; —; —; maxLength=4000; `pageTemplate[page.type] = dialog [explicit]`;
- `closureCode` — `<STRING>`; —; No; —; —; maxLength=4000; `pageTemplate[page.type] = dialog [explicit]`;
- `cancelCode` — `<STRING>`; —; No; —; —; maxLength=4000; `pageTemplate[page.type] = dialog [explicit]`;

### errorPage

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### standardTab

- `current` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `theme[navigation.type] = tabs [explicit]`;
- `currentFontAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `theme[navigation.type] = tabs [explicit]`;
- `nonCurrent` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `theme[navigation.type] = tabs [explicit]`;
- `nonCurrentFontAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `theme[navigation.type] = tabs [explicit]`;

### parentTab

- `current` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `theme[navigation.type] = tabs [explicit]`;
- `currentFontAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `theme[navigation.type] = tabs [explicit]`;
- `nonCurrent` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `theme[navigation.type] = tabs [explicit]`;
- `nonCurrentFontAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `theme[navigation.type] = tabs [explicit]`;

### imageBasedTab

- `current` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `nonCurrent` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `identifier` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `translatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### subscription

- `master` — `<@pageTemplate>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@pageTemplate>`; —; No; —; `<enum:[@/8842.262/universal-theme/blank, @/8842.262/universal-theme/drawer, @/8842.262/universal-theme/left-and-right-side-columns, @/8842.262/universal-theme/left-side-column, @/8842.262/universal-theme/login, @/8842.262/universal-theme/marquee, @/8842.262/universal-theme/minimal-no-navigation, @/8842.262/universal-theme/modal-dialog, @/8842.262/universal-theme/right-side-column, @/8842.262/universal-theme/standard, @/8842.262/universal-theme/wizard-modal-dialog]>`; —; `?`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
