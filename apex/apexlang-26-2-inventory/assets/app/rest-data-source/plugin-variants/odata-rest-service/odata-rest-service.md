# plugin-variants/odataRestService

- componentType: `restDataSource`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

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

### settings

- `resourcePath` — `<STRING>`;  This attribute provides the path to access the resource of the service. It will be  appended to the OData REST endpoint URL provided, which is the value of the URL Endpoint attribute. The resource path can include parameters.   Service Root URL (URL Endpoint) http://example.com:port/path/Service.svc Resource Path Categories(1)/Products ; Yes; —; —; maxLength=4000; —;
- `paramDefaultValues` — `<STRING>`; This Attribute is used to pass the default values for parameters in the Resource Path. This attribute is structured as follows: :param_name_1{param_value_1}:param_name_2{param_value_2}; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `supportedOdataOptions` — `<STRING>`; —; No; —; `<enum:[returnSortedResults:"Return Sorted Results", returnOnlySpecificCols:" Return only Specific Columns", rowSearch:"Row Search", resultsPagination:"Results Pagination", supportsEtag:"Supports ETag"]>`; acceptsArray, maxLength=4000; —;
- `supportedOdataFilters` — `<STRING>`; Specify whether these OData filter types are supported by this REST endpoint. If a filter type is not supported, &PRODUCT_NAME. will not attempt to pass that filter to the REST endpoint and rather execute the filter locally.; No; —; `<enum:[contains:"Contains", in:"In", startsWith:"Starts With", endsWith:"Ends With"]>`; acceptsArray, maxLength=4000; —;
- `caseInsensitiveFiltering` — `<STRING>`; —; Yes; `notSupported`; `<enum:[notSupported:"Not Supported", basedOnLowerCase:"Based on Lower Case", basedOnUpperCase:"Based on Upper Case"]>`; maxLength=4000; —;
- `sendQueryOptions` — `<STRING>`; Whether the OData query options are appended to the endpoint URL or passed as the request body of a HTTP POST request. Appended to the endpoint URL can lead to long URLs, potentially exceeding web server limits.; Yes; `appendToUrl`; `<enum:[appendToUrl:"Append to URL", passAsRequestBody:"Pass as Request Body"]>`; maxLength=4000; —;
- `returnTotalResultCount` — `<STRING>`; —; Yes; `notSupported`; `<enum:[notSupported:"Not Supported", inlineInResponse:"Inline in Response", separateHttpRequest:"Separate HTTP Request", inlineInResponseAllpages:"Inline in Response ("allpages")"]>`; maxLength=4000; —;

### source

- `type` — `<STRING>`; —; Yes; —; `<enum:[odataRestService:"OData REST Service"]>`; —; —;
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
