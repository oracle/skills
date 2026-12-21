# fieldTemplate

- componentType: `fieldTemplate`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/themes/<name>/field-templates/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; The display name of this template.; Yes; —; —; maxLength=255; —;
- `templateClass` — `<STRING>`; —; No; —; `<enum:[noLabel:"No Label", optionalLabel:"Optional Label", optionalLabelWithHelp:"Optional Label with Help", requiredLabel:"Required Label", requiredLabelWithHelp:"Required Label with Help", custom1:"Custom 1", custom2:"Custom 2", custom3:"Custom 3", custom4:"Custom 4", custom5:"Custom 5", custom6:"Custom 6", custom7:"Custom 7", custom8:"Custom 8"]>`; —; —;

### templateOptions

- `preset` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;
- `default` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;

### label

- `before` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `after` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### item

- `before` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `after` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `preText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `postText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### help

- `invoke` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `inline` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### error

- `beforeLabel` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `afterLabel` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `errorTemplate` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### fieldContainer

- `beforeLabelAndItem` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `afterLabelAndItem` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `identifier` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `translatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### subscription

- `master` — `<@fieldTemplate>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@fieldTemplate>`; —; No; —; `<enum:[@/8842.262/universal-theme/hidden, @/8842.262/universal-theme/optional, @/8842.262/universal-theme/optional-above, @/8842.262/universal-theme/optional-floating, @/8842.262/universal-theme/required, @/8842.262/universal-theme/required-above, @/8842.262/universal-theme/required-floating]>`; —; `?`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
