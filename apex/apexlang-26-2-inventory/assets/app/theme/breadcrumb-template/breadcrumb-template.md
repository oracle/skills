# breadcrumbTemplate

- componentType: `breadcrumbTemplate`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/themes/<name>/breadcrumb-templates/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; The display name of this template.; Yes; —; —; maxLength=255; —;
- `templateClass` — `<STRING>`; —; No; —; `<enum:[breadcrumb:"Breadcrumb", hierarchical:"Hierarchical", custom1:"Custom 1", custom2:"Custom 2", custom3:"Custom 3", custom4:"Custom 4", custom5:"Custom 5", custom6:"Custom 6", custom7:"Custom 7", custom8:"Custom 8"]>`; —; —;

### templateOptions

- `preset` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;
- `default` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;

### breadcrumb

- `startWith` — `<STRING>`; —; Yes; `parentToLeaf`; `<enum:[childBreadcrumbEntries:"Child Breadcrumb Entries", currentBreadcrumb:"Current Breadcrumb", parentBreadcrumbEntries:"Parent Breadcrumb Entries", parentToLeaf:"Parent to Leaf (breadcrumb style)"]>`; —; —;
- `beforeEntries` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `betweenEntries` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `maxEntries` — `<INTEGER>`; —; Yes; `12`; —; —; —;
- `afterEntries` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### entry

- `currentPage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `nonCurrentPage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `linkAttributes` — `<STRING>`; —; No; —; —; maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `identifier` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `translatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### subscription

- `master` — `<@breadcrumbTemplate>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@breadcrumbTemplate>`; —; No; —; `<enum:[@/8842.262/universal-theme/breadcrumb]>`; —; `?`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
