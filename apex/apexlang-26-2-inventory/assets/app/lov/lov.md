# lov

- componentType: `lov`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/lovs/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name of this list of values.; Yes; —; —; maxLength=255, textCase=UPPER; —;

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[staticValues:"Static Values", localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL", restSource:"REST Source", jsonDualityView:"JSON Duality View", jsonSource:"JSON Source", sampleData:"Sample Data"]>`; —; —;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `lov[source.location] = restEnabledSql [explicit]`;
- `sampleData` — `<STRING>`; —; Yes; —; `<enum:[employees:"Employees", tasks:"Tasks", products:"Products", projects:"Projects"]>`; —; `lov[source.location] = sampleData [explicit]`;
- `type` — `<STRING>`; —; Yes; `tableView`; `<enum:[tableView:"Table / View", sqlQuery:"SQL Query", functionBody:"Function Body returning SQL Query", propertyGraph:"Property Graph", legacySqlQuery:"Legacy SQL Query"]>`; deprecatedValues=legacySqlQuery; `lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`;
- `tableOwner` — `<STRING>`; —; No; —; —; —; `lov[source.type] = tableView [explicit]` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`);
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; `lov[source.type] = tableView [explicit]` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`);
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) and (`lov[source.type] = tableView [explicit]` or `lov[source.type] = propertyGraph [explicit]`);
- `graphOwner` — `<STRING>`; —; No; —; —; —; `lov[source.type] = propertyGraph [explicit]` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`);
- `graphName` — `<STRING>`; —; Yes; —; —; —; `lov[source.type] = propertyGraph [explicit]` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`);
- `matchClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `lov[source.type] = propertyGraph [explicit]` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`);
- `columnsClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `lov[source.type] = propertyGraph [explicit]` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) and (`lov[source.type] = sqlQuery [explicit]` or `lov[source.type] = legacySqlQuery [explicit]`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `lov[source.type] = functionBody [explicit]` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `lov[source.type] = functionBody [explicit]` and `lov[source.language] = plsql [explicit]` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `lov[source.type] = functionBody [explicit]` and `lov[source.language] = javaScript-mle [explicit]` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`);
- `restSource` — `<@restDataSource>`; —; Yes; —; —; lovType=COMPONENT; `lov[source.location] = restSource [explicit]`;
- `jsonDualityView` — `<@jsonDualityView>`; —; Yes; —; —; lovType=COMPONENT; `lov[source.location] = jsonDualityView [explicit]`;
- `jsonSource` — `<@jsonSource>`; —; Yes; —; —; lovType=COMPONENT; `lov[source.location] = jsonSource [explicit]`;
- `optimizerHint` — `<STRING>`; —; No; —; —; maxLength=255; `lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]` or `lov[source.location] = restSource [explicit]` or `lov[source.location] = jsonDualityView [explicit]` or `lov[source.location] = jsonSource [explicit]`;

### dataProfile

- `nestedRows` — `<@dataProfileColumn>`; —; No; —; —; lovType=COMPONENT; `lov[source.location] = restSource [explicit]` or `lov[source.location] = jsonDualityView [explicit]` or `lov[source.location] = jsonSource [explicit]`;

### restSynchronization

- `useLocalTable` — `<BOOLEAN>`; —; Yes; `false`; —; —; `lov[source.location] = restSource [explicit]`;

### externalFilterAndOrderBy

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `lov[source.location] = restSource [explicit]` and `lov[source.restSource] is present` and (`lov[restSynchronization.useLocalTable] = false` or `lov[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `filter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `lov[source.location] = restSource [explicit]` and `lov[source.restSource] is present` and `lov[externalFilterAndOrderBy.enabled] = true [explicit]` and (`lov[restSynchronization.useLocalTable] = false` or `lov[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `orderBy` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=255; `lov[source.location] = restSource [explicit]` and `lov[source.restSource] is present` and `lov[externalFilterAndOrderBy.enabled] = true [explicit]` and (`lov[restSynchronization.useLocalTable] = false` or `lov[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;

### localPostProcessing

- `type` — `<STRING>`; —; No; —; `<enum:[whereOrderByClause:"Where/Order By Clause", sqlQuery:"SQL Query", plsqlFunctionBody:"PL/SQL Function Body returning SQL Query"]>`; —; `lov[source.location] = restSource [explicit]` and `lov[source.restSource] is present` or `lov[source.location] = jsonDualityView [explicit]` and `lov[source.jsonDualityView] is present` or `lov[source.location] = jsonSource [explicit]` and `lov[source.jsonSource] is present`;
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; `lov[localPostProcessing.type] = whereOrderByClause` and (`lov[source.location] = restSource [explicit]` and `lov[source.restSource] is present` or `lov[source.location] = jsonDualityView [explicit]` and `lov[source.jsonDualityView] is present` or `lov[source.location] = jsonSource [explicit]` and `lov[source.jsonSource] is present`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `lov[localPostProcessing.type] = sqlQuery` and (`lov[source.location] = restSource [explicit]` and `lov[source.restSource] is present` or `lov[source.location] = jsonDualityView [explicit]` and `lov[source.jsonDualityView] is present` or `lov[source.location] = jsonSource [explicit]` and `lov[source.jsonSource] is present`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `lov[localPostProcessing.type] = plsqlFunctionBody` and (`lov[source.location] = restSource [explicit]` and `lov[source.restSource] is present` or `lov[source.location] = jsonDualityView [explicit]` and `lov[source.jsonDualityView] is present` or `lov[source.location] = jsonSource [explicit]` and `lov[source.jsonSource] is present`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `lov[localPostProcessing.type] = plsqlFunctionBody` and `lov[localPostProcessing.language] = plsql [explicit]` and (`lov[source.location] = restSource [explicit]` and `lov[source.restSource] is present` or `lov[source.location] = jsonDualityView [explicit]` and `lov[source.jsonDualityView] is present` or `lov[source.location] = jsonSource [explicit]` and `lov[source.jsonSource] is present`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `lov[localPostProcessing.type] = plsqlFunctionBody` and `lov[localPostProcessing.language] = javaScript-mle [explicit]` and (`lov[source.location] = restSource [explicit]` and `lov[source.restSource] is present` or `lov[source.location] = jsonDualityView [explicit]` and `lov[source.jsonDualityView] is present` or `lov[source.location] = jsonSource [explicit]` and `lov[source.jsonSource] is present`);

### remoteCache

- `caching` — `<STRING>`; —; No; —; `<enum:[allUsers:"For All Users", user:"By User", session:"By Session"]>`; —; `lov[source.location] = restEnabledSql [explicit]`;
- `timeout` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=255; `lov[source.location] = restEnabledSql [explicit]` and `lov[remoteCache.caching] is present`;

### columnMapping

- `return` — `<STRING>`; —; Yes; —; —; —; `lov[source.type] != legacySqlQuery` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) or `?`;
- `display` — `<STRING>`; —; No; —; —; —; `lov[source.type] != legacySqlQuery` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) or `?`;
- `defaultSort` — `<STRING>`; —; No; —; —; —; `lov[source.type] != legacySqlQuery` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) or `?`;
- `sortDirection` — `<STRING>`; —; Yes; `ascNullsLast`; `<enum:[ascNullsLast:"Ascending (Nulls Last)", ascNullsFirst:"Ascending (Nulls First)", descNullsLast:"Descending (Nulls Last)", descNullsFirst:"Descending (Nulls First)"]>`; —; `lov[source.type] != legacySqlQuery` and `lov[columnMapping.defaultSort] is present` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) or `?`;
- `group` — `<STRING>`; —; No; —; —; —; `lov[source.type] != legacySqlQuery` and `lov[columnMapping.defaultSort] is present` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) or `?`;
- `groupSortDirection` — `<STRING>`; —; Yes; `ascNullsLast`; `<enum:[ascNullsLast:"Ascending (Nulls Last)", ascNullsFirst:"Ascending (Nulls First)", descNullsLast:"Descending (Nulls Last)", descNullsFirst:"Descending (Nulls First)"]>`; —; `lov[source.type] != legacySqlQuery` and `lov[columnMapping.defaultSort] is present` and `lov[columnMapping.group] is present` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) or `?`;
- `icon` — `<STRING>`; —; No; —; —; —; `lov[source.type] != legacySqlQuery` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) or `?`;
- `quickPickRank` — `<STRING>`; —; No; —; —; —; `lov[source.type] != legacySqlQuery` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) or `?`;
- `oracleTextIndex` — `<STRING>`; —; No; —; —; —; `lov[source.type] != legacySqlQuery` and (`lov[source.location] = localDatabase [explicit]` or `lov[source.location] = restEnabledSql [explicit]`) or `?`;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### subscription

- `master` — `<@lov>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
