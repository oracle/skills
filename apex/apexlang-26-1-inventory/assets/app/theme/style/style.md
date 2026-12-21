# style

- componentType: `style`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=30; —;

### css

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;
- `cssClasses` — `<STRING>`; —; No; —; —; maxLength=255; —;

### themeRollerAttributes

- `readOnly` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `inputParameterFileUrls` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `outputCssFileUrl` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `jsonConfig` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=json; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `endUserCanPick` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `accessibilityTested` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### subscription

- `master` — `<@style>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@style>`; —; No; —; `<enum:[@/8842.261/universal-theme/Vita, @/8842.261/universal-theme/iris, @/8842.261/universal-theme/redwood-light, @/8842.261/universal-theme/vita-dark, @/8842.261/universal-theme/vita-red, @/8842.261/universal-theme/vita-slate]>`; —; `?`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
