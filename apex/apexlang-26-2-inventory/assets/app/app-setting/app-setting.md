# appSetting

- componentType: `appSetting`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `staticId` — `<STRING>`; Enter a unique Static ID for this application setting. Application settings enable developers to define application-level configuration options. The Static ID is used to identify this component in API calls or to refer to it in application export files. If you change the Static ID, dependent components will retain their references, but any existing API calls using the old ID must be updated manually.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### value

- `staticValue` — `<STRING>`; Enter the default value for this application setting.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `onUpgradeKeepValue` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### validation

- `required` — `<BOOLEAN>`; Specify whether this application setting is required and must always be set.; Yes; `false`; —; —; —;
- `validValues` — `<STRING>`; —; No; —; —; maxLength=4000; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### subscription

- `master` — `<@appSetting>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
