# templateOption

- componentType: `templateOption`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=30; —;
- `group` — `<@templateOptionGroup>`; —; No; —; —; lovType=COMPONENT; —;
- `sequence` — `<INTEGER>`; Enter the display sequence for this template option.; Yes; —; —; —; —;

### appearance

- `cssClasses` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=255; —;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `isAdvancedOption` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `staticId` — `<STRING>`; Enter a unique Static ID to identify this component in API calls or refer to it in application export files. If you change the Static ID, dependent components will retain their references, but any existing API calls using the old ID must be updated manually.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `identifier` — `<STRING>`; Deprecated. The internal name of this template option.; No; —; —; maxLength=255; —;

### subscription

- `master` — `<@templateOption>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@templateOption>`; —; No; —; `<enum:[@/8842.262/universal-theme/icon/push, @/8842.262/universal-theme/icon/spin, @/8842.262/universal-theme/text-with-icon/hide-icon-on-desktop, @/8842.262/universal-theme/text-with-icon/hide-label-on-mobile, @/8842.262/universal-theme/text-with-icon/lefticon, @/8842.262/universal-theme/text-with-icon/push, @/8842.262/universal-theme/text-with-icon/righticon, @/8842.262/universal-theme/text-with-icon/spin]>`; —; `?`;
