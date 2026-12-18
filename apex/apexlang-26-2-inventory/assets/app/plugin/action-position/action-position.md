# actionPosition

- componentType: `actionPosition`
- identifierRequired: true
- identifierProperty: `apexlangName`
- filePath: `shared-components/plugins/#plugin_type#/#identifier2##theme_static_id#/action-positions.apx`
- appliesWhen: `plugin[identification.type] = templateComponent`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Specify the name displayed for this action position in the Builder.; Yes; —; —; maxLength=255; —;
- `apexlangName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=40, metadataValidation=`{"regExp":"^([abcdefghijklmnopqrstuvwxyz0-9][abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0-9]*|APEXLANG\\$[0-9]+)$","error":{"en":"Value must start with a lower case letter (a-z) or digits (0-9) and can only contain letters and digits (0-9)."}}`; —;
- `staticId` — `<STRING>`; Specify the Static ID for this action position. This ID can be referenced in the partial template using the #STATIC_ID# syntax. If the position is of type link, #STATIC_ID_ATTR# can be used to reference the link attributes entered by the developer.; Yes; —; —; maxLength=255, textCase=UPPER, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `sequence` — `<INTEGER>`; Specify the display sequence for this plug-in action position in the Oracle APEX Builder.; Yes; —; —; —; —;

### position

- `type` — `<STRING>`; —; Yes; `link`; `<enum:[link:"Link", template:"Template"]>`; —; —;
- `predefinedTemplate` — `<@actionTemplate>`; —; No; —; —; lovType=COMPONENT; `actionPosition[position.type] = template [explicit]`;

### help

- `helpText` — `<STRING>`; Specify help text for this plug-in action position. The help text is displayed as context sensitive help for the action position in the Builder.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `quickPick` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
