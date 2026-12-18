# componentGroup

- componentType: `componentGroup`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/component-groups/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### subscription

- `master` — `<@componentGroup>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
