# pwaScreenshot

- componentType: `pwaScreenshot`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### label (direct group)

- `label` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### screenshot

- `url` — `<STRING>`; —; Yes; —; —; —; —;
- `sizes` — `<STRING>`; —; No; —; —; metadataValidation=`{"regExp":"^\\d+x\\d+$","error":{"en":"Screenshot size is invalid. Must be in the format <width>x<height>, for example 1024x768."}}`; —;
- `formFactor` — `<STRING>`; —; No; —; `<enum:[narrow:"Narrow", wide:"Wide"]>`; —; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
