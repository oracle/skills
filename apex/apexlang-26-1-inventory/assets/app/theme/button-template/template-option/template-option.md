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
- `master` — `<@templateOption>`; —; No; —; `<enum:[@/8842.261/universal-theme/icon/push, @/8842.261/universal-theme/icon/spin, @/8842.261/universal-theme/text-with-icon/hide-icon-on-desktop, @/8842.261/universal-theme/text-with-icon/hide-label-on-mobile, @/8842.261/universal-theme/text-with-icon/lefticon, @/8842.261/universal-theme/text-with-icon/push, @/8842.261/universal-theme/text-with-icon/righticon, @/8842.261/universal-theme/text-with-icon/spin]>`; —; `?`;
