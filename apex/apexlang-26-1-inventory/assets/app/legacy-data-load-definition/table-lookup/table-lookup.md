# tableLookup

- componentType: `tableLookup`
- identifierRequired: true
- identifierProperty: `columnName`
- appliesWhen: `legacyDataLoadDefinition[validation.skipValidation] = false`

## Properties

### identification (direct group)

- `columnName` — `<STRING>`; —; Yes; —; —; declarationIdentifier; —;

### source

- `tableOwner` — `<STRING>`; —; No; —; —; —; —;
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; —;
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; —;

### compareUploadWith

- `column` — `<STRING>`; —; Yes; —; —; —; —;
- `column2` — `<STRING>`; —; No; —; —; —; —;
- `column3` — `<STRING>`; —; No; —; —; —; —;

### lookup

- `returnColumn` — `<STRING>`; —; Yes; —; —; —; —;

### error

- `errorMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `insertNewValue` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
