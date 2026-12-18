# synchronizationStep

- componentType: `synchronizationStep`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `restDataSource[synchronization.localTableName] is present`

## Properties

### identification (direct group)

- `staticId` — `<STRING>`; Enter a static ID to uniquely identify a synchronization step.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `active` — `<BOOLEAN>`; Whether this step will be executed or not.; Yes; `true`; —; —; —;

### externalFilter

- `filter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
