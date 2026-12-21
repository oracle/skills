# buildOption

- componentType: `buildOption`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/build-options.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a name for this build option. Build options are predefined settings that determine whether or not components within an application are enabled.; Yes; —; —; maxLength=255; —;

### status

- `status` — `<STRING>`; —; Yes; `exclude`; `<enum:[include:"Include", exclude:"Exclude"]>`; —; —;
- `defaultOnExport` — `<STRING>`; —; No; —; `<enum:[exclude:"Exclude", include:"Include"]>`; —; —;
- `onUpgradeKeepStatus` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `featureIdentifier` — `<STRING>`; —; No; —; —; maxLength=4000; —;

### subscription

- `master` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
