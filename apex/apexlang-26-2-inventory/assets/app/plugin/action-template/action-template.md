# actionTemplate

- componentType: `actionTemplate`
- identifierRequired: true
- identifierProperty: `apexlangName`
- filePath: `shared-components/plugins/#plugin_type#/#identifier2##theme_static_id#/action-templates.apx`
- appliesWhen: `plugin[identification.type] = templateComponent`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Specify the name displayed for this action template in the Builder.; Yes; —; —; maxLength=255; —;
- `apexlangName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=40, metadataValidation=`{"regExp":"^([abcdefghijklmnopqrstuvwxyz0-9][abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0-9]*|APEXLANG\\$[0-9]+)$","error":{"en":"Value must start with a lower case letter (a-z) or digits (0-9) and can only contain letters and digits (0-9)."}}`; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[button:"Button", menu:"Menu"]>`; —; —;

### template

- `actionTemplate` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html, maxLength=30000; —;

### help

- `helpText` — `<STRING>`; Specify help text for this plug-in action template. The help text is displayed as context sensitive help for the action template in the Builder.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `translatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
