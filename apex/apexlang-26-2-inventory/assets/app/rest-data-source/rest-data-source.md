# restDataSource

- componentType: `restDataSource`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/rest-data-sources/<filename>.apx`

## Properties

### dataProfile

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `format` — `<STRING>`; —; Yes; `json`; `<enum:[csv:"CSV", json:"JSON", xml:"XML"]>`; —; —;
- `rowSelector` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`;
- `containsSingleRow` — `<BOOLEAN>`; —; Yes; `false`; —; —; `dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`;
- `singleRowSelector` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfile[dataProfile.containsSingleRow] = false [explicit]` and `dataProfile[dataProfile.format] != csv [explicit]` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`);
- `useRawSelectors` — `<BOOLEAN>`; —; Yes; `false`; —; —; `dataProfile[dataProfile.format] = json [explicit]`;
- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### identification (direct group)

- `name` — `<STRING>`; Enter a name of the REST Data Source.; Yes; —; —; maxLength=255; —;

### source

- `type` — `<STRING>`; —; Yes; —; `<enum:[http:"HTTP", http:"HTTP", oci:"OCI", oci:"OCI", odataRestService:"OData REST Service", odataRestService:"OData REST Service", oracleCloudAppsBoss:"Oracle Cloud Applications (BOSS) REST Service", oracleCloudAppsBoss:"Oracle Cloud Applications (BOSS) REST Service", oracleCloudAppsSaas:"Oracle Cloud Applications (SaaS) REST Service", oracleCloudAppsSaas:"Oracle Cloud Applications (SaaS) REST Service", ords:"ORDS", ords:"ORDS", restEnabledSqlQuery:"REST Enabled SQL Query", restEnabledSqlQuery:"REST Enabled SQL Query"]>`; —; —;
- `remoteServer` — `<@restDataSourceServer>`; —; Yes; —; —; lovType=COMPONENT; `restDataSource[source.type] != restEnabledSqlQuery`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `restDataSource[source.type] = restEnabledSqlQuery`;
- `urlPathPrefix` — `<STRING>`; —; Yes; —; —; maxLength=500; —;

### advanced

- `encoding` — `<STRING>`; —; No; —; `<enum:[iso-8859-6:"Arabic ISO-8859-6", windows-1256:"Arabic Windows 1256", big5:"Chinese Big5", gbk:"Chinese GBK", iso-8859-5:"Cyrillic ISO-8859-5", koi8-r:"Cyrillic KOI8-R", koi8-u:"Cyrillic KOI8-U", windows-1251:"Cyrillic Windows 1251", iso-8859-2:"Eastern European ISO-8859-2", windows-1250:"Eastern European Windows 1250", iso-8859-7:"Greek ISO-8859-7", windows-1253:"Greek Windows 1253", iso-8859-8-i:"Hebrew ISO-8859-8-i", windows-1255:"Hebrew Windows 1255", euc-jp:"Japanese EUC", shift-jis:"Japanese Shift JIS", euc-kr:"Korean EUC", iso-8859-4:"Northern European ISO-8859-4", windows-1257:"Northern European Windows 1257", iso-8859-3:"Southern European ISO-8859-3", tis-620:"Thai TIS-620", iso-8859-9:"Turkish ISO-8859-9", windows-1254:"Turkish Windows 1254", us-ascii:"US-ASCII", utf-16be:"Unicode UTF-16 Big Endian", utf-16le:"Unicode UTF-16 Little Endian", utf-8:"Unicode UTF-8", windows-1258:"Vietnamese Windows 1258", iso-8859-1:"Western European ISO-8859-1", windows-1252:"Western European Windows 1252"]>`; —; —;
- `numericChars` — `<STRING>`; —; No; —; —; maxLength=2; —;
- `xmlNamespaces` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `dataProfile[dataProfile.format] = xml [explicit]`;
- `csvSeparator` — `<STRING>`; —; No; —; —; maxLength=5; `dataProfile[dataProfile.format] = csv [explicit]`;
- `csvEnclosedBy` — `<STRING>`; —; No; —; —; maxLength=1; `dataProfile[dataProfile.format] = csv [explicit]`;
- `skipRows` — `<NUMBER>`; —; No; —; —; —; `dataProfile[dataProfile.format] = csv [explicit]`;
- `firstLineContainsHeaders` — `<BOOLEAN>`; —; Yes; `true`; —; —; `dataProfile[dataProfile.format] = csv [explicit]`;
- `staticId` — `<STRING>`; Use the Static ID to reference the REST Data Source in API Calls.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `passEcid` — `<STRING>`; —; No; —; —; —; —;
- `httpTransferTimeout` — `<INTEGER>`; —; No; —; —; —; —;
- `openapiUrl` — `<STRING>`; —; No; —; —; maxLength=4000; —;

### authentication

- `credentials` — `<@webCredential>`; —; No; —; —; lovType=COMPONENT; —;
- `server` — `<@authenticationServer>`; —; No; —; —; lovType=COMPONENT; `restDataSource[authentication.credentials] is present`;
- `urlPathPrefix` — `<STRING>`; —; No; —; —; maxLength=500; `restDataSource[authentication.credentials] is present` and `restDataSource[authentication.server] is present`;

### synchronization

- `jobIsActive` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `localTableOwner` — `<STRING>`; —; No; —; —; —; —;
- `localTableName` — `<STRING>`; —; No; —; —; maxLength=128; —;
- `nestedRows` — `<@dataProfileColumn>`; —; No; —; —; lovType=COMPONENT; `restDataSource[synchronization.localTableName] is present`;
- `type` — `<STRING>`; —; Yes; `append`; `<enum:[append:"Append", merge:"Merge", fullRefreshDelete:"Full Refresh - Delete", fullRefreshTruncate:"Full Refresh - Truncate"]>`; —; `restDataSource[synchronization.localTableName] is present`;
- `schedule` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=255; `restDataSource[synchronization.localTableName] is present`;
- `commitInterval` — `<INTEGER>`; —; No; —; —; —; `restDataSource[synchronization.localTableName] is present`;
- `httpRequestLimit` — `<INTEGER>`; —; No; —; —; —; `restDataSource[synchronization.localTableName] is present`;

### synchronizationRateLimit

- `timeframe` — `<INTEGER>`; —; No; —; —; —; `restDataSource[synchronization.localTableName] is present`;
- `httpRequests` — `<INTEGER>`; —; Yes; —; —; —; `restDataSource[synchronization.localTableName] is present` and `restDataSource[synchronizationRateLimit.timeframe] is present`;
- `whenExceeded` — `<STRING>`; —; Yes; `raiseError`; `<enum:[raiseError:"Raise Error", wait:"Wait"]>`; —; `restDataSource[synchronization.localTableName] is present` and `restDataSource[synchronizationRateLimit.timeframe] is present`;

### invocationScope

- `type` — `<STRING>`; —; No; —; `<enum:[staticValue:"Static Value", item:"Item", sqlQuery:"SQL Query (return single value)", expression:"Expression", functionBody:"Function Body"]>`; —; `restDataSource[authentication.credentials] is present`;
- `text` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none; `restDataSource[authentication.credentials] is present` and `restDataSource[invocationScope.type] = staticValue`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `restDataSource[authentication.credentials] is present` and `restDataSource[invocationScope.type] = staticValue`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `restDataSource[authentication.credentials] is present` and `restDataSource[invocationScope.type] = sqlQuery`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `restDataSource[authentication.credentials] is present` and `restDataSource[invocationScope.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `restDataSource[authentication.credentials] is present` and `restDataSource[invocationScope.type] = functionBody` and `restDataSource[invocationScope.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `restDataSource[authentication.credentials] is present` and `restDataSource[invocationScope.type] = functionBody` and `restDataSource[invocationScope.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `restDataSource[authentication.credentials] is present` and `restDataSource[invocationScope.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `restDataSource[authentication.credentials] is present` and `restDataSource[invocationScope.type] = expression` and `restDataSource[invocationScope.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `restDataSource[authentication.credentials] is present` and `restDataSource[invocationScope.type] = expression` and `restDataSource[invocationScope.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `restDataSource[authentication.credentials] is present` and `restDataSource[invocationScope.type] = expression` and `restDataSource[invocationScope.language] = javaScript-mle [explicit]`;

### restSourceCatalog

- `name` — `<STRING>`; —; No; —; —; —; —;
- `service` — `<STRING>`; —; No; —; —; —; —;
- `version` — `<STRING>`; —; No; —; —; —; —;

### subscription

- `master` — `<@restDataSource>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
