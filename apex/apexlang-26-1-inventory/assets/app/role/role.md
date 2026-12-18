# role

- componentType: `role`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/acl-roles.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### description

- `description` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### subscription

- `master` — `<@role>`; —; No; —; —; lovType=COMPONENT; —;
