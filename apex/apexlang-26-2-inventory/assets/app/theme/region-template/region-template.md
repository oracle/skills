# regionTemplate

- componentType: `regionTemplate`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/themes/<name>/region-templates/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; The display name of this template.; Yes; —; —; maxLength=255; —;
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

- `landmarkType` — `<STRING>`; Define the default landmark type to be used for this region template. When this region template is used by a region, this will be the landmark type exposed to screen reader users, unless this has been overridden at region level. Note: In order for this functionality to work, the Template attribute must include the #REGION_LANDMARK_ATTRIBUTES# substitution string. This should be defined on the main container element of the template. Landmarks provide a powerful way to identify the organization and structure of a web page. The structural information conveyed visually to users should be represented programmatically in the markup using landmark roles. The use of landmarks roles support keyboard navigation to the structure of a web page for screen reader users, and can be used as targets for browser extensions for enhanced keyboard navigation. The W3C ARIA Landmarks site provides useful information, including a good reference implementation (click on the 'Show Landmarks' button to visualise well defined landmarks). (help links: https://www.w3.org/WAI/ARIA/apg/example-index/landmarks/index.html) [original linked help: {"en":"<p>Define the default landmark type to be used for this region template. When this region template is used by a region, this will be the landmark type exposed to screen reader users, unless this has been overridden at region level.</p>\\n<p>Note: In order for this functionality to work, the Template attribute must include the <code>#REGION_LANDMARK_ATTRIBUTES#</code> substitution string. This should be defined on the main container element of the template.</p>\\n<p>Landmarks provide a powerful way to identify the organization and structure of a web page. The structural information conveyed visually to users should be represented programmatically in the markup using landmark roles. The use of landmarks roles support keyboard navigation to the structure of a web page for screen reader users, and can be used as targets for browser extensions for enhanced keyboard navigation.</p>\\n<p>The <a rel=\\"noopener noreferrer external\\" target=\\"_blank\\" href=\\"https://www.w3.org/WAI/ARIA/apg/example-index/landmarks/index.html\\">W3C ARIA Landmarks site</a> provides useful information, including a good reference implementation (click on the 'Show Landmarks' button to visualise well defined landmarks).</p>"}]; No; —; `<enum:[banner:"Banner", complementary:"Complementary", contentInfo:"Content Info", form:"Form", main:"Main", navigation:"Navigation", region:"Region", search:"Search"]>`; —; —;
- `regionTitleHtmlId` — `<STRING>`; —; No; —; —; maxLength=255; —;

### javaScript

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;
- `executeWhenPageLoads` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; —;

### css

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `identifier` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `translatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### subscription

- `master` — `<@regionTemplate>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@regionTemplate>`; —; No; —; `<enum:[@/8842.262/universal-theme/alert, @/8842.262/universal-theme/blank-with-attributes, @/8842.262/universal-theme/blank-with-attributes-no-grid, @/8842.262/universal-theme/buttons-container, @/8842.262/universal-theme/cards-container, @/8842.262/universal-theme/carousel-container, @/8842.262/universal-theme/collapsible, @/8842.262/universal-theme/content-block, @/8842.262/universal-theme/hero, @/8842.262/universal-theme/image, @/8842.262/universal-theme/inline-dialog, @/8842.262/universal-theme/inline-drawer, @/8842.262/universal-theme/inline-popup, @/8842.262/universal-theme/interactive-report, @/8842.262/universal-theme/item-container, @/8842.262/universal-theme/login, @/8842.262/universal-theme/search-results-container, @/8842.262/universal-theme/standard, @/8842.262/universal-theme/tabs-container, @/8842.262/universal-theme/title-bar, @/8842.262/universal-theme/wizard-container]>`; —; `?`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
