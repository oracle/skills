# appSetting

- componentType: `appSetting`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### value

- `staticValue` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `onUpgradeKeepValue` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### validation

- `required` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `validValues` — `<STRING>`; —; No; —; —; maxLength=4000; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### subscription

- `master` — `<@appSetting>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
