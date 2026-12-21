# version

- componentType: `version`
- identifierRequired: true
- identifierProperty: `workflowVersion`

## Properties

### identification (direct group)

- `workflowVersion` — `<STRING>`; Version of this workflow.; Yes; —; —; declarationIdentifier, maxLength=255; —;

### settings

- `state` — `<STRING>`; —; Yes; `inDevelopment`; `<enum:[inDevelopment:"In Development", active:"Active", inactive:"Inactive"]>`; maxLength=128; —;

### additionalData

- `type` — `<STRING>`; Select how additional data is queried that can be used to evaluate variables,         participants and conditions during the execution of the activities of the workflow..; No; —; `<enum:[tableView:"Table / View", sqlQuery:"SQL Query"]>`; —; —;
- `tableOwner` — `<STRING>`; —; No; —; —; —; `version[additionalData.type] = tableView`;
- `tableName` — `<STRING>`; —; Yes; —; —; —; `version[additionalData.type] = tableView`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `version[additionalData.type] = sqlQuery`;

### columnMapping

- `primaryKeyColumn` — `<STRING>`; The primary key column for the table which will serve as the system of records during execution of this workflow version.; Yes; —; —; —; `version[additionalData.type] = tableView`;

### advanced

- `debugLevel` — `<STRING>`; —; No; —; `<enum:[info:"Info", warning:"Warning", error:"Error", trace:"Trace"]>`; —; —;
- `diagram` — `<STRING>`; —; No; —; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
