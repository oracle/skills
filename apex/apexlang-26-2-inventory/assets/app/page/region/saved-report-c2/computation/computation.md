# computation

- componentType: `computation`
- identifierRequired: true
- identifierProperty: `columnName`
- appliesWhen: `region[identification.type] = interactiveReport`

## Properties

### identification (direct group)

- `columnName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=128; —;
- `identifier` — `<STRING>`; —; Yes; —; —; maxLength=3, metadataValidation=`{"regExp":"^C[0-9]{2}$","error":{"en":"Identifier is invalid. Must start with an uppercase \"C\" followed by two numbers."}}`; —;

### source

- `expression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; —;
- `dataType` — `<STRING>`; —; Yes; —; `<enum:[varchar2:"Varchar2", date:"Date", number:"Number", clob:"Clob", boolean:"Boolean", other:"Other"]>`; —; —;

### label

- `column` — `<STRING>`; —; Yes; —; —; maxLength=4000; —;

### appearance

- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; `computation[source.dataType] = number` or `computation[source.dataType] = date`;
