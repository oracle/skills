# componentGroup

- componentType: `componentGroup`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/component-groups/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Component Group Name; Yes; —; —; maxLength=255; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### subscription

- `master` — `<@componentGroup>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
