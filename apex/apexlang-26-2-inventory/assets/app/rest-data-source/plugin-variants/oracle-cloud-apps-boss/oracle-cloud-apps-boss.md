# plugin-variants/oracleCloudAppsBoss

- componentType: `restDataSource`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### settings

- `discoverReferences` — `<BOOLEAN>`; Set this property to Yes to also include the first level of referenced objects as additional, read-only information for the BOSS endpoint when discovering and rediscovering the data profile. When set to No, APEX includes only the endpoint's root business object attributes. You can include others as needed by editing the Data Profile.; Yes; `false`; —; —; —;
- `useBulkDml` — `<BOOLEAN>`; Bulk DML improves performance by grouping multiple delete, update, and insert operations against this REST service into a single exchange with the remote server. Oracle recommends disabling this setting only if you encounter functional issues with a particular BOSS service endpoint while using bulk DML.; Yes; `true`; —; —; —;
- `rootResourceName` — `<STRING>`; Provides the case-sensitive name of the root business object resource. All bulk operations related to this REST service use its root resource's bulk endpoint. For an Oracle Cloud Applications (BOSS) REST Service, this is typically the name of the top-level business object like "order", even when the service you are working with might be a nested resource like the order's line items. For example, when working with a REST service endpoint URL like https://example.org/api/boss/data/objects/demomodule/v1/order or a nested resource like https://example.org/api/boss/data/objects/demomodule/v1/order/12345/orderlines, in both cases the root resource name is "order". For a new REST data source, APEX will set this name automatically, but an existing REST data source can enable bulk DML operations by entering the appropriate root resource name.; No; —; —; maxLength=4000; —;
- `useTotalResults` — `<BOOLEAN>`; An Oracle Cloud Applications (BOSS) REST Service supports returning the total number of results, even if only a subset is returned (for example, the first page). In certain situations, this total row computation may add unwanted runtime overhead. You can disable APEX's use of this feature for this data source by setting the value to No.; Yes; `false`; —; —; —;
- `usePagination` — `<BOOLEAN>`; In general, Oracle Cloud Applications (BOSS) REST services support retrieving results a page at a time. However, if this data source's endpoint does not support the "$offset" parameter, then set this property to No to disable pagination.; Yes; `true`; —; —; —;
- `resourceType` — `<STRING>`; This setting is configured automatically for new REST Data Sources. Set it to Search View if the endpoint is a BOSS search view to use full text keyword search for &PRODUCT_NAME. row searches. Set it to Extraction View if the endpoint is an extraction view. Otherwise, leave the default Business Object/View setting.; Yes; `businessObjectView`; `<enum:[businessObjectView:"Business Object/View", searchView:"Search View", extractionView:"Extraction View"]>`; maxLength=4000; —;

### dataProfile

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `format` — `<STRING>`; —; Yes; `json`; `<enum:[csv:"CSV", json:"JSON", xml:"XML"]>`; —; —;
- `rowSelector` — `<STRING>`; —; No; —; —; maxLength=255; ?;
- `containsSingleRow` — `<BOOLEAN>`; —; Yes; `false`; —; —; ?;
- `singleRowSelector` — `<STRING>`; —; No; —; —; maxLength=255; ?;
- `useRawSelectors` — `<BOOLEAN>`; —; Yes; `false`; —; —; ?;
- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### identification (direct group)

- `name` — `<STRING>`; Enter a name of the REST Data Source.; Yes; —; —; maxLength=255; —;

### source

- `type` — `<STRING>`; —; Yes; —; `<enum:[oracleCloudAppsBoss:"Oracle Cloud Applications (BOSS) REST Service"]>`; —; —;
- `remoteServer` — `<@restDataSourceServer>`; —; Yes; —; —; lovType=COMPONENT; ?;
- `urlPathPrefix` — `<STRING>`; —; Yes; —; —; maxLength=500; —;

### advanced

- `encoding` — `<STRING>`; —; No; —; `<enum:[iso-8859-6:"Arabic ISO-8859-6", windows-1256:"Arabic Windows 1256", big5:"Chinese Big5", gbk:"Chinese GBK", iso-8859-5:"Cyrillic ISO-8859-5", koi8-r:"Cyrillic KOI8-R", koi8-u:"Cyrillic KOI8-U", windows-1251:"Cyrillic Windows 1251", iso-8859-2:"Eastern European ISO-8859-2", windows-1250:"Eastern European Windows 1250", iso-8859-7:"Greek ISO-8859-7", windows-1253:"Greek Windows 1253", iso-8859-8-i:"Hebrew ISO-8859-8-i", windows-1255:"Hebrew Windows 1255", euc-jp:"Japanese EUC", shift-jis:"Japanese Shift JIS", euc-kr:"Korean EUC", iso-8859-4:"Northern European ISO-8859-4", windows-1257:"Northern European Windows 1257", iso-8859-3:"Southern European ISO-8859-3", tis-620:"Thai TIS-620", iso-8859-9:"Turkish ISO-8859-9", windows-1254:"Turkish Windows 1254", us-ascii:"US-ASCII", utf-16be:"Unicode UTF-16 Big Endian", utf-16le:"Unicode UTF-16 Little Endian", utf-8:"Unicode UTF-8", windows-1258:"Vietnamese Windows 1258", iso-8859-1:"Western European ISO-8859-1", windows-1252:"Western European Windows 1252"]>`; —; —;
- `numericChars` — `<STRING>`; —; No; —; —; maxLength=2; —;
- `xmlNamespaces` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; ?;
- `csvSeparator` — `<STRING>`; —; No; —; —; maxLength=5; ?;
- `csvEnclosedBy` — `<STRING>`; —; No; —; —; maxLength=1; ?;
- `skipRows` — `<NUMBER>`; —; No; —; —; —; ?;
- `firstLineContainsHeaders` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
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


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### source

- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; ?;
