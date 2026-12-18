# listTemplate

- componentType: `listTemplate`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/themes/<name>/list-templates/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; The display name of this template.; Yes; —; —; maxLength=255; —;
- `templateClass` — `<STRING>`; —; No; —; `<enum:[buttonList:"Button List", horizontalImagesWithLabelList:"Horizontal Images with Label List", horizontalLinksList:"Horizontal Links List", pullDownMenu:"Pull Down Menu", pullDownMenuWithImage:"Pull Down Menu with Image", tabbedNavigationList:"Tabbed Navigation List", verticalImagesList:"Vertical Images List", verticalOrderedList:"Vertical Ordered List", verticalSidebarList:"Vertical Sidebar List", verticalUnorderedListWithBullets:"Vertical Unordered List with Bullets", verticalUnorderedListWithoutBullets:"Vertical Unordered List without Bullets", wizardProgressList:"Wizard Progress List", custom1:"Custom 1", custom2:"Custom 2", custom3:"Custom 3", custom4:"Custom 4", custom5:"Custom 5", custom6:"Custom 6", custom7:"Custom 7", custom8:"Custom 8", hierarchicalExpanding:"Hierarchical Expanding", hierarchicalExpanded:"Hierarchical Expanded"]>`; —; —;

### templateOptions

- `preset` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;
- `default` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;

### list

- `beforeEntries` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `betweenEntries` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `afterEntries` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### entry

- `current` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `currentWithSublist` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `noncurrent` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `noncurrentWithSublist` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### firstEntry

- `current` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `currentWithSublist` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `noncurrent` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `noncurrentWithSublist` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### sublist

- `beforeEntries` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `betweenEntries` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `afterEntries` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### sublistEntry

- `current` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `currentWithSublist` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `noncurrent` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `noncurrentWithSublist` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### javaScript

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;
- `executeWhenPageLoads` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; —;

### css

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;
- `inline` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=css; —;

### attributeDescriptions

- `a01` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a02` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a03` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a04` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a05` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a06` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a07` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a08` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a09` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a10` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a11` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a12` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a13` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a14` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a15` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a16` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a17` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a18` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a19` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `a20` — `<STRING>`; —; No; —; —; maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `identifier` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `translatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### subscription

- `master` — `<@listTemplate>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@listTemplate>`; —; No; —; `<enum:[@/8842.262/universal-theme/badge-list, @/8842.262/universal-theme/cards, @/8842.262/universal-theme/links-list, @/8842.262/universal-theme/media-list, @/8842.262/universal-theme/menu-bar, @/8842.262/universal-theme/menu-popup, @/8842.262/universal-theme/navigation-bar, @/8842.262/universal-theme/side-navigation-menu, @/8842.262/universal-theme/tabs, @/8842.262/universal-theme/top-navigation-mega-menu, @/8842.262/universal-theme/top-navigation-menu, @/8842.262/universal-theme/top-navigation-tabs, @/8842.262/universal-theme/wizard-progress]>`; —; `?`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
