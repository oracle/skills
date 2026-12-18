# pwaScreenshot

- componentType: `pwaScreenshot`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### label (direct group)

- `label` — `<STRING>`; Identify the label of the PWA screenshot that is used for accessibility purposes when installing the PWA.; Yes; —; —; maxLength=255; —;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### screenshot

- `url` — `<STRING>`; Identifies the target URL which this PWA screenshot opens.; Yes; —; —; —; —;
- `sizes` — `<STRING>`; —; No; —; —; metadataValidation=`{"regExp":"^\\d+x\\d+$","error":{"en":"Screenshot size is invalid. Must be in the format <width>x<height>, for example 1024x768."}}`; —;
- `formFactor` — `<STRING>`; —; No; —; `<enum:[narrow:"Narrow", wide:"Wide"]>`; —; —;

### advanced

- `staticId` — `<STRING>`; Enter a unique Static ID to identify this component in API calls or refer to it in application export files. If you change the Static ID, dependent components will retain their references, but any existing API calls using the old ID must be updated manually.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
