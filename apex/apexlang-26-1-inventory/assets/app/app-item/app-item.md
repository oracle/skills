# appItem

- componentType: `appItem`
- identifierRequired: true
- identifierProperty: `name`
- filePath: `shared-components/app-items.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, textCase=UPPER; —;
- `scope` — `<STRING>`; —; Yes; `app`; `<enum:[app:"Application", global:"Global"]>`; —; —;

### security

- `sessionStateDataType` — `<STRING>`; —; Yes; `varchar`; `<enum:[number:"NUMBER", varchar:"VARCHAR"]>`; —; —;
- `sessionStateProtection` — `<STRING>`; —; Yes; `restricted`; `<enum:[unrestricted:"Unrestricted", checksumRequiredAppLevel:"Checksum Required - Application Level", checksumRequiredUserLevel:"Checksum Required - User Level", checksumRequiredSessionLevel:"Checksum Required - Session Level", restricted:"Restricted - May not be set from browser"]>`; —; —;
- `escapeSpecialChars` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### subscription

- `master` — `<@appItem>`; —; No; —; —; lovType=COMPONENT; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
