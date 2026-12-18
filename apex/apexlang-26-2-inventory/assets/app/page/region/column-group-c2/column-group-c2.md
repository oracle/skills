# columnGroup

- componentType: `columnGroup`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = interactiveGrid`

## Properties

### heading (direct group)

- `heading` — `<STRING>`; Enter the group heading text.; Yes; —; —; maxLength=4000; —;
- `alternativeLabel` — `<STRING>`; —; No; —; —; maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
