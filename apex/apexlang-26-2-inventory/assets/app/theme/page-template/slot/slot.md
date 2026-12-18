# slot

- componentType: `slot`
- identifierRequired: true
- identifierProperty: `apexlangName`

## Properties

### identification (direct group)

- `name` — `<STRING>`; The display name of this slot.; Yes; —; —; maxLength=30; —;
- `apexlangName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=40, metadataValidation=`{"regExp":"^([abcdefghijklmnopqrstuvwxyz0-9][abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0-9]*|APEXLANG\\$[0-9]+)$","error":{"en":"Value must start with a lower case letter (a-z) or digits (0-9) and can only contain letters and digits (0-9)."}}`; —;
- `staticId` — `<STRING>`; —; Yes; —; —; maxLength=30, textCase=UPPER, metadataValidation=`{"regExp":"^[ABCDEFGHIJKLMNOPQRSTUVWXYZ0-9_]*$","error":{"en":"Static Identifier contains invalid characters. Only letters, numbers and underscores are supported."}}`; —;

### supports

- `regions` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `items` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `buttons` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### gridLayout

- `gridSupport` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `maxFixedColumns` — `<INTEGER>`; —; No; —; —; —; —;
- `newRow` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
