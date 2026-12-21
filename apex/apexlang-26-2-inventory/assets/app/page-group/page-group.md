# pageGroup

- componentType: `pageGroup`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `page-groups.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name of the page group.; Yes; —; —; maxLength=255; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `sequence` — `<INTEGER>`; —; No; —; —; —; —;

### description

- `description` — `<STRING>`; Enter a description for this page group.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
