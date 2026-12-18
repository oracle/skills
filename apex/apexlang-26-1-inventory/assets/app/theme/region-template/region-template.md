# regionTemplate

- componentType: `regionTemplate`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/themes/<name>/region-templates/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `templateClass` — `<STRING>`; —; No; —; `<enum:[borderlessRegion, bracketedRegion, breadcrumbRegion, buttonRegionWithTitle, buttonRegionWithoutTitle, chartRegion, formRegion, hideAndShowRegion, listRegionWithIcon, navigationRegion, navigationRegionAlternative1, regionWithoutButtonsAndTitle, regionWithoutTitle, reportFilterMultiRow, reportFilterSingleRow, reportsRegion, reportsRegion100Width, reportsRegionAlternative1, sidebarRegion, sidebarRegionAlternative1, wizardRegion, wizardRegionWithIcon, custom1, custom2, custom3, custom4, custom5, custom6, custom7, custom8]>`; —; —;

### templateOptions

- `preset` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;
- `default` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;

### region

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;
- `image` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;
- `htmlTableAttributes` — `<STRING>`; —; No; —; —; maxLength=255; —;

### subRegions

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;
- `header` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;
- `headerEntry` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### accessibility

- `landmarkType` — `<STRING>`; —; No; —; `<enum:[banner:"Banner", complementary:"Complementary", contentInfo:"Content Info", form:"Form", main:"Main", navigation:"Navigation", region:"Region", search:"Search"]>`; —; —;
- `regionTitleHtmlId` — `<STRING>`; —; No; —; —; maxLength=255; —;

### javaScript

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;
- `executeWhenPageLoads` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; —;

### css

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `identifier` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `translatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### subscription

- `master` — `<@regionTemplate>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@regionTemplate>`; —; No; —; `<enum:[@/8842.261/universal-theme/alert, @/8842.261/universal-theme/blank-with-attributes, @/8842.261/universal-theme/blank-with-attributes-no-grid, @/8842.261/universal-theme/buttons-container, @/8842.261/universal-theme/cards-container, @/8842.261/universal-theme/carousel-container, @/8842.261/universal-theme/collapsible, @/8842.261/universal-theme/content-block, @/8842.261/universal-theme/hero, @/8842.261/universal-theme/image, @/8842.261/universal-theme/inline-dialog, @/8842.261/universal-theme/inline-drawer, @/8842.261/universal-theme/inline-popup, @/8842.261/universal-theme/interactive-report, @/8842.261/universal-theme/item-container, @/8842.261/universal-theme/login, @/8842.261/universal-theme/search-results-container, @/8842.261/universal-theme/standard, @/8842.261/universal-theme/tabs-container, @/8842.261/universal-theme/title-bar, @/8842.261/universal-theme/wizard-container]>`; —; `?`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
