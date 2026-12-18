# role

- componentType: `role`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/acl-roles.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a descriptive name for the role. This name must be unique within the application.; Yes; —; —; maxLength=255; —;

### description

- `description` — `<STRING>`; Enter a description for this role.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; Use the Static ID to reference the role in API Calls.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### subscription

- `master` — `<@role>`; —; No; —; —; lovType=COMPONENT; —;
