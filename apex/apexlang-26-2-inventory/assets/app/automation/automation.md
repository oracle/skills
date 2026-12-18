# automation

- componentType: `automation`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/automations/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Name of this automation.; Yes; —; —; maxLength=255; —;

### execution

- `type` — `<STRING>`; —; Yes; `scheduled`; `<enum:[onDemand:"On Demand", scheduled:"Scheduled"]>`; —; —;
- `scheduleExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=255; `automation[execution.type] = scheduled [explicit]`;
- `scheduleStatus` — `<STRING>`; —; Yes; `disabled`; `<enum:[active:"Active", disabled:"Disabled", error:"Disabled (Error)"]>`; —; `automation[execution.type] = scheduled [explicit]`;
- `actionsInitiatedOn` — `<STRING>`; —; Yes; `rowsReturned`; `<enum:[rowsReturned:"Rows returned", noRowsReturned:"No Rows returned", functionBodyReturningBoolean:"Function Body Returning Boolean", always:"Always"]>`; —; —;

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL", restSource:"REST Source", jsonDualityView:"JSON Duality View", jsonSource:"JSON Source", sampleData:"Sample Data"]>`; —; `automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`;
- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL"]>`; —; `automation[execution.actionsInitiatedOn] = functionBodyReturningBoolean [explicit]`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `automation[source.location] = restEnabledSql [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = functionBodyReturningBoolean [explicit]`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `automation[execution.actionsInitiatedOn] = functionBodyReturningBoolean [explicit]` or (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and `automation[source.type] = functionBody [explicit]` and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `automation[source.language] = plsql [explicit]` and (`automation[execution.actionsInitiatedOn] = functionBodyReturningBoolean [explicit]` or (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and `automation[source.type] = functionBody [explicit]` and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`));
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `automation[source.language] = javaScript-mle [explicit]` and (`automation[execution.actionsInitiatedOn] = functionBodyReturningBoolean [explicit]` or (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and `automation[source.type] = functionBody [explicit]` and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`));
- `sampleData` — `<STRING>`; —; Yes; —; `<enum:[employees:"Employees", tasks:"Tasks", products:"Products", projects:"Projects"]>`; —; `automation[source.location] = sampleData [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`);
- `type` — `<STRING>`; —; Yes; `tableView`; `<enum:[tableView:"Table / View", sqlQuery:"SQL Query", functionBody:"Function Body returning SQL Query", propertyGraph:"Property Graph"]>`; —; (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`);
- `tableOwner` — `<STRING>`; —; No; —; —; —; `automation[source.type] = tableView [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`);
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; `automation[source.type] = tableView [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`);
- `includeRowidColumn` — `<BOOLEAN>`; —; Yes; `false`; —; —; `automation[source.location] = restEnabledSql [explicit]` and `automation[source.type] = tableView [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) or `?`;
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`) and (`automation[source.type] = tableView [explicit]` or `automation[source.type] = propertyGraph [explicit]`);
- `graphOwner` — `<STRING>`; —; No; —; —; —; `automation[source.type] = propertyGraph [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`);
- `graphName` — `<STRING>`; —; Yes; —; —; —; `automation[source.type] = propertyGraph [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`);
- `matchClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `automation[source.type] = propertyGraph [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`);
- `columnsClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `automation[source.type] = propertyGraph [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`);
- `orderByClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=255; (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`) and (`automation[source.type] = tableView [explicit]` or `automation[source.type] = propertyGraph [explicit]`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `automation[source.type] = sqlQuery [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]`);
- `restSource` — `<@restDataSource>`; —; Yes; —; —; lovType=COMPONENT; `automation[source.location] = restSource [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`);
- `jsonDualityView` — `<@jsonDualityView>`; —; Yes; —; —; lovType=COMPONENT; `automation[source.location] = jsonDualityView [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`);
- `jsonSource` — `<@jsonSource>`; —; Yes; —; —; lovType=COMPONENT; `automation[source.location] = jsonSource [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`);
- `optimizerHint` — `<STRING>`; —; No; —; —; maxLength=255; (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = localDatabase [explicit]` or `automation[source.location] = restEnabledSql [explicit]` or `automation[source.location] = restSource [explicit]` or `automation[source.location] = jsonDualityView [explicit]` or `automation[source.location] = jsonSource [explicit]`);

### dataProfile

- `nestedRows` — `<@dataProfileColumn>`; —; No; —; —; lovType=COMPONENT; (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = restSource [explicit]` or `automation[source.location] = jsonDualityView [explicit]` or `automation[source.location] = jsonSource [explicit]`);

### restSynchronization

- `useLocalTable` — `<BOOLEAN>`; —; Yes; `false`; —; —; `automation[source.location] = restSource [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`);

### externalFilterAndOrderBy

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `automation[source.location] = restSource [explicit]` and `automation[source.restSource] is present` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[restSynchronization.useLocalTable] = false` or `automation[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `filter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `automation[source.location] = restSource [explicit]` and `automation[source.restSource] is present` and `automation[externalFilterAndOrderBy.enabled] = true [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[restSynchronization.useLocalTable] = false` or `automation[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `orderBy` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=255; `automation[source.location] = restSource [explicit]` and `automation[source.restSource] is present` and `automation[externalFilterAndOrderBy.enabled] = true [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[restSynchronization.useLocalTable] = false` or `automation[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;

### localPostProcessing

- `type` — `<STRING>`; —; No; —; `<enum:[whereOrderByClause:"Where/Order By Clause", sqlQuery:"SQL Query", plsqlFunctionBody:"PL/SQL Function Body returning SQL Query"]>`; —; (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = restSource [explicit]` and `automation[source.restSource] is present` or `automation[source.location] = jsonDualityView [explicit]` and `automation[source.jsonDualityView] is present` or `automation[source.location] = jsonSource [explicit]` and `automation[source.jsonSource] is present`);
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; `automation[localPostProcessing.type] = whereOrderByClause` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = restSource [explicit]` and `automation[source.restSource] is present` or `automation[source.location] = jsonDualityView [explicit]` and `automation[source.jsonDualityView] is present` or `automation[source.location] = jsonSource [explicit]` and `automation[source.jsonSource] is present`);
- `orderByClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=255; `automation[localPostProcessing.type] = whereOrderByClause` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = restSource [explicit]` and `automation[source.restSource] is present` or `automation[source.location] = jsonDualityView [explicit]` and `automation[source.jsonDualityView] is present` or `automation[source.location] = jsonSource [explicit]` and `automation[source.jsonSource] is present`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `automation[localPostProcessing.type] = sqlQuery` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = restSource [explicit]` and `automation[source.restSource] is present` or `automation[source.location] = jsonDualityView [explicit]` and `automation[source.jsonDualityView] is present` or `automation[source.location] = jsonSource [explicit]` and `automation[source.jsonSource] is present`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `automation[localPostProcessing.type] = plsqlFunctionBody` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = restSource [explicit]` and `automation[source.restSource] is present` or `automation[source.location] = jsonDualityView [explicit]` and `automation[source.jsonDualityView] is present` or `automation[source.location] = jsonSource [explicit]` and `automation[source.jsonSource] is present`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `automation[localPostProcessing.type] = plsqlFunctionBody` and `automation[localPostProcessing.language] = plsql [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = restSource [explicit]` and `automation[source.restSource] is present` or `automation[source.location] = jsonDualityView [explicit]` and `automation[source.jsonDualityView] is present` or `automation[source.location] = jsonSource [explicit]` and `automation[source.jsonSource] is present`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `automation[localPostProcessing.type] = plsqlFunctionBody` and `automation[localPostProcessing.language] = javaScript-mle [explicit]` and (`automation[execution.actionsInitiatedOn] = rowsReturned [explicit]` or `automation[execution.actionsInitiatedOn] = noRowsReturned [explicit]`) and (`automation[source.location] = restSource [explicit]` and `automation[source.restSource] is present` or `automation[source.location] = jsonDualityView [explicit]` and `automation[source.jsonDualityView] is present` or `automation[source.location] = jsonSource [explicit]` and `automation[source.jsonSource] is present`);

### columnMapping

- `primaryKeyColumn` — `<STRING>`; Specify the primary key column within the query result. The value of this column will be added to the log messages, in order to allow correlating log messages to source rows.; No; —; —; —; `automation[execution.actionsInitiatedOn] = rowsReturned [explicit]`;

### actionExecution

- `commit` — `<STRING>`; —; Yes; `once`; `<enum:[once:"Once", eachRow:"Each Row"]>`; —; `automation[execution.actionsInitiatedOn] = rowsReturned [explicit]`;
- `maxRowsToProcess` — `<INTEGER>`; —; No; —; —; —; `automation[execution.actionsInitiatedOn] = rowsReturned [explicit]`;
- `actionErrorHandling` — `<STRING>`; —; Yes; `ignore`; `<enum:[ignore:"Ignore", terminate:"Terminate Automation", disable:"Disable Automation"]>`; —; —;

### additionalCodeExecution

- `plsqlCode` — `<STRING>`; Enter a PL/SQL anonymous block of code that contains procedures to be called for Initialization or Cleanup of the automation, or before action processing for each row.  For performance reasons you can also store this code in a PL/SQL package in the database.; No; —; —; multiline, fenceLanguage=plsql; —;
- `initProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `beforeRowProcessingProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `cleanupProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; —;

### advanced

- `staticId` — `<STRING>`; Static ID for this automation. The static ID is used when manually executing the automation with the APEX_AUTOMATION package (APEX_AUTOMATION.EXECUTE).; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[rowsReturned:"Rows returned", noRowsReturned:"No Rows returned", expression:"Expression", functionBody:"Function Body", never:"Never"]>`; —; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `automation[serverSideCondition.type] = rowsReturned` or `automation[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `automation[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `automation[serverSideCondition.type] = expression` and `automation[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `automation[serverSideCondition.type] = expression` and `automation[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `automation[serverSideCondition.type] = expression` and `automation[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `automation[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `automation[serverSideCondition.type] = functionBody` and `automation[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `automation[serverSideCondition.type] = functionBody` and `automation[serverSideCondition.language] = javaScript-mle [explicit]`;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
