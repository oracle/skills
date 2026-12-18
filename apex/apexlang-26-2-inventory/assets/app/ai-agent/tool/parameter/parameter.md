# parameter

- componentType: `parameter`
- identifierRequired: true
- identifierProperty: `name`
- appliesWhen: `tool[identification.executionPoint] = onDemand` and (`tool[identification.type] in [executeClientsideCode, executeServersideCode, retrieveData]` or `?`)

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=30, textCase=UPPER; —;
- `description` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### value

- `dataType` — `<STRING>`; —; Yes; `varchar2`; `<enum:[varchar2:"VARCHAR2", clob:"CLOB", number:"NUMBER", boolean:"BOOLEAN"]>`; —; —;

### validation

- `required` — `<BOOLEAN>`; Specify whether a value for this parameter must always be provided by the AI Service.; Yes; `true`; —; —; —;
- `allowedValues` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=json, maxLength=4000; `parameter[value.dataType] = varchar2 [explicit]` or `parameter[value.dataType] = number [explicit]`;
