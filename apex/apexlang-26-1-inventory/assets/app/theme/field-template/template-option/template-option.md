# templateOption

- componentType: `templateOption`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=30; —;
- `group` — `<@templateOptionGroup>`; —; No; —; —; lovType=COMPONENT; —;
- `sequence` — `<INTEGER>`; —; Yes; —; —; —; —;

### appearance

- `cssClasses` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=255; —;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `isAdvancedOption` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `identifier` — `<STRING>`; —; No; —; —; maxLength=255; —;

### subscription

- `master` — `<@templateOption>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@templateOption>`; —; No; —; `<enum:[@/8842.261/universal-theme/required-above/indicator-asterisk, @/8842.261/universal-theme/required-above/indicator-label, @/8842.261/universal-theme/required-floating/indicator-asterisk, @/8842.261/universal-theme/required-floating/indicator-label, @/8842.261/universal-theme/required/indicator-asterisk, @/8842.261/universal-theme/required/indicator-label]>`; —; `?`;
