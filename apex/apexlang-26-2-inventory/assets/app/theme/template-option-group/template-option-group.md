# templateOptionGroup

- componentType: `templateOptionGroup`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/themes/<name>/template-option-groups.apx`

## Properties

### identification (direct group)

- `templateType` — `<STRING>`; —; Yes; —; `<enum:[button:"Button", item:"Item", region:"Region", report:"Report", list:"List", page:"Page", breadcrumb:"Breadcrumb"]>`; —; —;
- `name` — `<STRING>`; —; Yes; —; —; maxLength=30; —;
- `sequence` — `<INTEGER>`; —; Yes; —; —; —; —;

### settings

- `nullText` — `<STRING>`; —; No; —; —; maxLength=30; —;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `isAdvancedOption` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `identifier` — `<STRING>`; Deprecated. Specifies the internal name of this template option group.; No; —; —; maxLength=255; —;

### subscription

- `master` — `<@templateOptionGroup>`; —; No; —; —; lovType=COMPONENT; `?`;
