# actionPosition

- componentType: `actionPosition`
- identifierRequired: true
- identifierProperty: `apexlangName`
- filePath: `shared-components/plugins/#plugin_type#/#identifier2##theme_static_id#/action-positions.apx`
- appliesWhen: `plugin[identification.type] = templateComponent`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `apexlangName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=40, metadataValidation=`{"regExp":"^([abcdefghijklmnopqrstuvwxyz0-9][abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0-9]*|APEXLANG\\$[0-9]+)$","error":{"en":"Value must start with a lower case letter (a-z) or digits (0-9) and can only contain letters and digits (0-9)."}}`; —;
- `staticId` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; —;
- `sequence` — `<INTEGER>`; —; Yes; —; —; —; —;

### position

- `type` — `<STRING>`; —; Yes; `link`; `<enum:[link:"Link", template:"Template"]>`; —; —;
- `predefinedTemplate` — `<@actionTemplate>`; —; No; —; —; lovType=COMPONENT; `actionPosition[position.type] = template [explicit]`;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `quickPick` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
