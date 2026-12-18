# restDataSourceServer

- componentType: `restDataSourceServer`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `workspace-components/rest-data-source-servers/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### endpointUrl

- `url` — `<STRING>`; —; Yes; —; —; maxLength=4000; —;

### dynamicConfig

- `plsqlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql, maxLength=32000; —;
- `procedureName` — `<STRING>`; —; No; —; —; maxLength=255; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `promptOnInstall` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `httpsHostName` — `<STRING>`; —; No; —; —; maxLength=500; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
