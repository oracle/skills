# outParameter

- componentType: `outParameter`
- identifierRequired: false
- appliesWhen: `process[identification.type] = webService` or `process[identification.type] = legacyWebService`

## Properties

### identification (direct group)

- `parameterId` — `<STRING>`; —; Yes; —; —; —; —;
- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### parameter

- `items` — `<STRING>`; —; No; —; —; acceptsArray, textCase=UPPER; —;
