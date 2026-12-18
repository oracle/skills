# tableLookup

- componentType: `tableLookup`
- identifierRequired: true
- identifierProperty: `columnName`
- appliesWhen: `legacyDataLoadDefinition[validation.skipValidation] = false`

## Properties

### identification (direct group)

- `columnName` — `<STRING>`; —; Yes; —; —; declarationIdentifier; —;

### source

- `tableOwner` — `<STRING>`; —; Yes; —; —; —; —;
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; —;
- `whereClause` — `<STRING>`; The where clause will be used as part of the SQL used to retrieve the Return Column from the lookup table.; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; —;

### compareUploadWith

- `column` — `<STRING>`; —; Yes; —; —; —; —;
- `column2` — `<STRING>`; —; No; —; —; —; —;
- `column3` — `<STRING>`; —; No; —; —; —; —;

### lookup

- `returnColumn` — `<STRING>`; Select the name of the column returned by the table lookup. This value will be inserted into the load column specified, and is generally the key value of the parent in a foreign key relationship. For example: DEPTNO.; Yes; —; —; —; —;

### error

- `errorMessage` — `<STRING>`; The error message will be displayed to end users when an error occurs with trying to retrieve the return column from the lookup table using the lookup column(s) provided.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `insertNewValue` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
