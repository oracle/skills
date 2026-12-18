# entry

- componentType: `entry`
- identifierRequired: true
- identifierProperty: `apexlangName`

## Properties

### identification

- `apexlangName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=40, metadataValidation=`{"regExp":"^([abcdefghijklmnopqrstuvwxyz0-9][abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0-9]*|APEXLANG\\$[0-9]+)$","error":{"en":"Value must start with a lower case letter (a-z) or digits (0-9) and can only contain letters and digits (0-9)."}}`; —;

### entry (direct group)

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `display` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `return` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `quickPick` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `deprecated` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
