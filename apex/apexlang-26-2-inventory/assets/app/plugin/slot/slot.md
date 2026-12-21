# slot

- componentType: `slot`
- identifierRequired: true
- identifierProperty: `apexlangName`
- filePath: `shared-components/plugins/#plugin_type#/#identifier2##theme_static_id#/slots.apx`
- appliesWhen: `plugin[identification.type] = templateComponent`

## Properties

### identification (direct group)

- `name` — `<STRING>`; The name of a plug-in slot.; Yes; —; —; maxLength=30; —;
- `apexlangName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=40, metadataValidation=`{"regExp":"^([abcdefghijklmnopqrstuvwxyz0-9][abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0-9]*|APEXLANG\\$[0-9]+)$","error":{"en":"Value must start with a lower case letter (a-z) or digits (0-9) and can only contain letters and digits (0-9)."}}`; —;
- `staticId` — `<STRING>`; —; Yes; —; —; maxLength=30, textCase=UPPER, metadataValidation=`{"regExp":"^[ABCDEFGHIJKLMNOPQRSTUVWXYZ0-9_]*$","error":{"en":"Static Identifier contains invalid characters. Only letters, numbers and underscores are supported."}}`; —;

### supports

- `regions` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `regionTypes` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=json; `slot[supports.regions] = true [explicit]`;
- `items` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `itemTypes` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=json; `slot[supports.items] = true [explicit]`;
- `buttons` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### gridLayout

- `gridSupport` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `maxFixedColumns` — `<INTEGER>`; —; No; —; —; —; —;
- `newRow` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
