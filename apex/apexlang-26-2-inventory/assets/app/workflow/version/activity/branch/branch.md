# branch

- componentType: `branch`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `activity[identification.type] = parallelFlow`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Name of this parallel flow branch.; Yes; —; —; maxLength=255; —;

### label

- `label` — `<STRING>`; An optional, user friendly, translatable label for the branch.; No; —; —; maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `diagram` — `<STRING>`; —; No; —; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
