# restEnabledSqlDatabase

- componentType: `restEnabledSqlDatabase`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `workspace-components/remote-databases/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### endpointUrl

- `url` — `<STRING>`; —; Yes; —; —; maxLength=4000; —;

### authentication

- `credentials` — `<@webCredential>`; —; Yes; —; —; lovType=COMPONENT; —;

### database

- `databaseType` — `<STRING>`; —; No; —; `<enum:[oracle:"Oracle", mysql:"MySQL"]>`; —; —;
- `databaseInfo` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `restEnabledSqlDatabase[database.databaseType] is present`;

### databaseSession

- `initPlsqlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql, maxLength=4000; —;
- `cleanupPlsqlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql, maxLength=4000; —;

### session

- `defaultSchema` — `<STRING>`; —; No; —; —; maxLength=255; `restEnabledSqlDatabase[database.databaseType] = mysql`;
- `mysqlSqlModes` — `<STRING>`; —; No; —; —; maxLength=4000; `restEnabledSqlDatabase[database.databaseType] = mysql`;

### dynamicConfig

- `plsqlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql, maxLength=32000; —;
- `procedureName` — `<STRING>`; —; No; —; —; maxLength=255; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `promptOnInstall` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `httpsHostName` — `<STRING>`; —; No; —; —; maxLength=500; —;
- `ordsVersion` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `serverTimeZone` — `<STRING>`; —; No; —; —; maxLength=255; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
