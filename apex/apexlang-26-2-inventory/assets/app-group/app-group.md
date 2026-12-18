# appGroup

- componentType: `appGroup`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `workspace-components/app-groups/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Identifies the name of the application group.; Yes; —; —; maxLength=255; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
