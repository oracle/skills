# basicAuthenticationParameter

- componentType: `basicAuthenticationParameter`
- identifierRequired: false
- appliesWhen: `process[identification.type] = webService` or `process[identification.type] = legacyWebService`

## Properties

### identification (direct group)

- `parameterId` — `<STRING>`; —; Yes; —; —; —; —;
- `name` — `<STRING>`; —; No; —; —; maxLength=255; —;

### parameter

- `source` — `<STRING>`; —; Yes; —; `<enum:[item:"Item", staticValue:"Static Value", plsqlFunctionBody:"PL/SQL Function Body"]>`; —; —;
- `staticValue` — `<STRING>`; —; No; —; —; —; `basicAuthenticationParameter[parameter.source] = staticValue`;
- `item` — `<STRING>`; —; Yes; —; —; textCase=UPPER; `basicAuthenticationParameter[parameter.source] = item`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `basicAuthenticationParameter[parameter.source] = plsqlFunctionBody`;
