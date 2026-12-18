# aggregate

- componentType: `aggregate`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = interactiveGrid`

## Properties

### aggregate (direct group)

- `column` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; —;
- `function` — `<STRING>`; —; Yes; `sum`; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; —;
- `showGrandTotal` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `tooltip` — `<STRING>`; —; No; —; —; —; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `enabled` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
