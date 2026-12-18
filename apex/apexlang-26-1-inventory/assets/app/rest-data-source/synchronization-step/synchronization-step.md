# synchronizationStep

- componentType: `synchronizationStep`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `restDataSource[synchronization.localTableName] is present`

## Properties

### identification (direct group)

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `active` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### externalFilter

- `filter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
