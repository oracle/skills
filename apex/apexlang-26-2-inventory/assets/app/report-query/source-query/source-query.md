# sourceQuery

- componentType: `sourceQuery`
- identifierRequired: false

## Properties

### identification (direct group)

- `name` — `<STRING>`; Name of this report query source.; Yes; —; —; maxLength=255; —;
- `sequence` — `<INTEGER>`; —; Yes; —; —; —; —;

### dataLoop

- `name` — `<STRING>`; —; Conditional; —; —; maxLength=255, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"1455","hasToExist":true,"type":"FEATURES","values":["AOP_SERVER"],"componentTypeId":"1000"}]}; —;

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL", restSource:"REST Source", jsonDualityView:"JSON Duality View", jsonSource:"JSON Source", sampleData:"Sample Data"]>`; —; —;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `sourceQuery[source.location] = restEnabledSql [explicit]`;
- `sampleData` — `<STRING>`; —; Yes; —; `<enum:[employees:"Employees", tasks:"Tasks", products:"Products", projects:"Projects"]>`; —; `sourceQuery[source.location] = sampleData [explicit]`;
- `type` — `<STRING>`; —; Yes; `tableView`; `<enum:[tableView:"Table / View", sqlQuery:"SQL Query", functionBody:"Function Body returning SQL Query", propertyGraph:"Property Graph"]>`; —; `sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`;
- `tableOwner` — `<STRING>`; —; No; —; —; —; `sourceQuery[source.type] = tableView [explicit]` and (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`);
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; `sourceQuery[source.type] = tableView [explicit]` and (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`);
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`) and (`sourceQuery[source.type] = tableView [explicit]` or `sourceQuery[source.type] = propertyGraph [explicit]`);
- `graphOwner` — `<STRING>`; —; No; —; —; —; `sourceQuery[source.type] = propertyGraph [explicit]` and (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`);
- `graphName` — `<STRING>`; —; Yes; —; —; —; `sourceQuery[source.type] = propertyGraph [explicit]` and (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`);
- `matchClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `sourceQuery[source.type] = propertyGraph [explicit]` and (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`);
- `columnsClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `sourceQuery[source.type] = propertyGraph [explicit]` and (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`);
- `orderByClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=255; (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`) and (`sourceQuery[source.type] = tableView [explicit]` or `sourceQuery[source.type] = propertyGraph [explicit]`);
- `sqlQuery` — `<STRING>`; Specify the SQL Query to define the report query:  select [col1], [col2], [col3], ...   from ...  where ...  order by ...   When the Report Query returns JSON and one or more columns are in a JSON format, then such columns can be aliased to indicate that the JSON value must not be encoded as a string in the resulting document:  select [col1], [col2] as "{}[col2]", ...   from ... ; Yes; —; —; multiline, fenceLanguage=sql; `sourceQuery[source.type] = sqlQuery [explicit]` and (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `sourceQuery[source.type] = functionBody [explicit]` and (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `sourceQuery[source.type] = functionBody [explicit]` and `sourceQuery[source.language] = plsql [explicit]` and (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `sourceQuery[source.type] = functionBody [explicit]` and `sourceQuery[source.language] = javaScript-mle [explicit]` and (`sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]`);
- `restSource` — `<@restDataSource>`; —; Yes; —; —; lovType=COMPONENT; `sourceQuery[source.location] = restSource [explicit]`;
- `jsonDualityView` — `<@jsonDualityView>`; —; Yes; —; —; lovType=COMPONENT; `sourceQuery[source.location] = jsonDualityView [explicit]`;
- `jsonSource` — `<@jsonSource>`; —; Yes; —; —; lovType=COMPONENT; `sourceQuery[source.location] = jsonSource [explicit]`;
- `optimizerHint` — `<STRING>`; —; No; —; —; maxLength=255; `sourceQuery[source.location] = localDatabase [explicit]` or `sourceQuery[source.location] = restEnabledSql [explicit]` or `sourceQuery[source.location] = restSource [explicit]` or `sourceQuery[source.location] = jsonDualityView [explicit]` or `sourceQuery[source.location] = jsonSource [explicit]`;

### dataProfile

- `nestedRows` — `<@dataProfileColumn>`; —; No; —; —; lovType=COMPONENT; `sourceQuery[source.location] = restSource [explicit]` or `sourceQuery[source.location] = jsonDualityView [explicit]` or `sourceQuery[source.location] = jsonSource [explicit]`;

### restSynchronization

- `useLocalTable` — `<BOOLEAN>`; —; Yes; `false`; —; —; `sourceQuery[source.location] = restSource [explicit]`;

### externalFilterAndOrderBy

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `sourceQuery[source.location] = restSource [explicit]` and `sourceQuery[source.restSource] is present` and (`sourceQuery[restSynchronization.useLocalTable] = false` or `sourceQuery[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `filter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `sourceQuery[source.location] = restSource [explicit]` and `sourceQuery[source.restSource] is present` and `sourceQuery[externalFilterAndOrderBy.enabled] = true [explicit]` and (`sourceQuery[restSynchronization.useLocalTable] = false` or `sourceQuery[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `orderBy` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=255; `sourceQuery[source.location] = restSource [explicit]` and `sourceQuery[source.restSource] is present` and `sourceQuery[externalFilterAndOrderBy.enabled] = true [explicit]` and (`sourceQuery[restSynchronization.useLocalTable] = false` or `sourceQuery[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;

### localPostProcessing

- `type` — `<STRING>`; —; No; —; `<enum:[whereOrderByClause:"Where/Order By Clause", sqlQuery:"SQL Query", plsqlFunctionBody:"PL/SQL Function Body returning SQL Query"]>`; —; `sourceQuery[source.location] = restSource [explicit]` and `sourceQuery[source.restSource] is present` or `sourceQuery[source.location] = jsonDualityView [explicit]` and `sourceQuery[source.jsonDualityView] is present` or `sourceQuery[source.location] = jsonSource [explicit]` and `sourceQuery[source.jsonSource] is present`;
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; `sourceQuery[localPostProcessing.type] = whereOrderByClause` and (`sourceQuery[source.location] = restSource [explicit]` and `sourceQuery[source.restSource] is present` or `sourceQuery[source.location] = jsonDualityView [explicit]` and `sourceQuery[source.jsonDualityView] is present` or `sourceQuery[source.location] = jsonSource [explicit]` and `sourceQuery[source.jsonSource] is present`);
- `orderByClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=255; `sourceQuery[localPostProcessing.type] = whereOrderByClause` and (`sourceQuery[source.location] = restSource [explicit]` and `sourceQuery[source.restSource] is present` or `sourceQuery[source.location] = jsonDualityView [explicit]` and `sourceQuery[source.jsonDualityView] is present` or `sourceQuery[source.location] = jsonSource [explicit]` and `sourceQuery[source.jsonSource] is present`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `sourceQuery[localPostProcessing.type] = sqlQuery` and (`sourceQuery[source.location] = restSource [explicit]` and `sourceQuery[source.restSource] is present` or `sourceQuery[source.location] = jsonDualityView [explicit]` and `sourceQuery[source.jsonDualityView] is present` or `sourceQuery[source.location] = jsonSource [explicit]` and `sourceQuery[source.jsonSource] is present`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `sourceQuery[localPostProcessing.type] = plsqlFunctionBody` and (`sourceQuery[source.location] = restSource [explicit]` and `sourceQuery[source.restSource] is present` or `sourceQuery[source.location] = jsonDualityView [explicit]` and `sourceQuery[source.jsonDualityView] is present` or `sourceQuery[source.location] = jsonSource [explicit]` and `sourceQuery[source.jsonSource] is present`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `sourceQuery[localPostProcessing.type] = plsqlFunctionBody` and `sourceQuery[localPostProcessing.language] = plsql [explicit]` and (`sourceQuery[source.location] = restSource [explicit]` and `sourceQuery[source.restSource] is present` or `sourceQuery[source.location] = jsonDualityView [explicit]` and `sourceQuery[source.jsonDualityView] is present` or `sourceQuery[source.location] = jsonSource [explicit]` and `sourceQuery[source.jsonSource] is present`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `sourceQuery[localPostProcessing.type] = plsqlFunctionBody` and `sourceQuery[localPostProcessing.language] = javaScript-mle [explicit]` and (`sourceQuery[source.location] = restSource [explicit]` and `sourceQuery[source.restSource] is present` or `sourceQuery[source.location] = jsonDualityView [explicit]` and `sourceQuery[source.jsonDualityView] is present` or `sourceQuery[source.location] = jsonSource [explicit]` and `sourceQuery[source.jsonSource] is present`);

### remoteCache

- `caching` — `<STRING>`; —; No; —; `<enum:[allUsers:"For All Users", user:"By User", session:"By Session"]>`; —; `sourceQuery[source.location] = restEnabledSql [explicit]`;
- `timeout` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=255; `sourceQuery[source.location] = restEnabledSql [explicit]` and `sourceQuery[remoteCache.caching] is present`;
