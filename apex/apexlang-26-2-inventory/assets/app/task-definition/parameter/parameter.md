# parameter

- componentType: `parameter`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `label` — `<STRING>`; An end-user friendly name of the task parameter.; Yes; —; —; maxLength=255; —;
- `dataType` — `<STRING>`; —; Yes; `string`; `<enum:[string:"String"]>`; —; —;

### validation

- `required` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### advanced

- `showOnTaskDetails` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `updatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
