# plugin-variants/http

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

- `paginationType` — `<STRING>`; —; No; —; `<enum:[pageSizeAndFetchOffset:"Page Size and Fetch Offset", pageSizeAndPageNo:"Page Size and Page Number", pageNo:"Page Number", pageSizeAndPageToken:"Page Size and Page Token"]>`; maxLength=4000; —;
- `pageSizeUrlParam` — `<STRING>`; Provide the URL parameter to specify the page size to be requested from the REST API. Typical values are limit, page_size or per_page. Do not add this parameter within REST Data Source Parameters. &PRODUCT_NAME. will add it automatically when executing the HTTP request.; No; —; —; maxLength=255; `restDataSource[settings.paginationType] = pageSizeAndFetchOffset` or `restDataSource[settings.paginationType] = pageSizeAndPageNo` or `restDataSource[settings.paginationType] = pageSizeAndPageToken`;
- `pageSizeMax` — `<NUMBER>`; Provide the maximum amount of rows per page, which the REST API allows to fetch. &PRODUCT_NAME. will not attempt to request more rows per page. When using Page Size and Page Number pagination type, this attribute is required, as &PRODUCT_NAME. relies on the page size to map page numbers to row ranges and to fetch the correct pages from the REST API. Make sure that the REST API actually returns that amount of rows, since &PRODUCT_NAME. assumes a requested page to be the last page, if the response contains less rows than requested.; No; —; —; —; `restDataSource[settings.paginationType] = pageSizeAndPageNo` or `restDataSource[settings.paginationType] = pageSizeAndFetchOffset` or `restDataSource[settings.paginationType] = pageSizeAndPageToken`;
- `pageNoUrlParam` — `<STRING>`; Provide the URL parameter to specify the Page Number to request from the REST API. A typical value is page. Do not add this parameter within REST Data Source Parameters. &PRODUCT_NAME. will add it automatically when executing the HTTP request.; Yes; —; —; maxLength=255; `restDataSource[settings.paginationType] = pageSizeAndPageNo` or `restDataSource[settings.paginationType] = pageNo`;
- `indexOfFirstPage` — `<STRING>`; Specify whether the REST API starts counting pages at index "0" or "1".; Yes; `1`; `<enum:[1:"1", 0:"0"]>`; maxLength=4000; `restDataSource[settings.paginationType] = pageSizeAndPageNo` or `restDataSource[settings.paginationType] = pageNo`;
- `fixedPageSize` — `<NUMBER>`; Provide the page size (number of rows per page), which is determined by the REST API. Typically this information can be found in the documentation of the REST API. Make sure to specify the correct value here: if the value is not accurate, rows will be missing or duplicated when &PRODUCT_NAME. fetches data from the REST API.; Yes; —; —; —; `restDataSource[settings.paginationType] = pageNo`;
- `rowOffsetUrlParam` — `<STRING>`; Provide the URL parameter to specify the offset, which denotes the rows to skip before the first row is returned. Do not add this parameter within REST Data Source Parameters. &PRODUCT_NAME. will add it automatically when executing the HTTP request.; Yes; —; —; maxLength=255; `restDataSource[settings.paginationType] = pageSizeAndFetchOffset`;
- `rowOffsetType` — `<STRING>`; Choose whether the Offset parameter specifies the Amount of Rows to Skip, or the First Row to Fetch.; Yes; `rowsToSkip`; `<enum:[rowsToSkip:"Rows to Skip", firstRowToFetch:"First Row to Fetch"]>`; maxLength=4000; `restDataSource[settings.paginationType] = pageSizeAndFetchOffset`;
- `pageTokenUrlParam` — `<STRING>`; Provide the URL parameter to specify the page token, which serves as pointer to retrieve the next page of results from the REST API. Do not add this parameter within REST Data Source Parameters. &PRODUCT_NAME. will add it automatically when executing the HTTP request.; Yes; —; —; maxLength=4000; `restDataSource[settings.paginationType] = pageSizeAndPageToken`;
- `nextPageTokenSelector` — `<STRING>`; Provide the selector to extract the next page token attribute, which is returned as part of the REST API response.; Yes; —; —; maxLength=4000; `restDataSource[settings.paginationType] = pageSizeAndPageToken`;
- `hasMoreRowsSelector` — `<STRING>`; If the response REST API returns information about whether there are additional pages, provide the selector to extract this attribute here. Specifying a Has More Rows Selector is not required, but it helps &PRODUCT_NAME. to save additional HTTP requests (which would return no data) when all data has already been fetched.; No; —; —; maxLength=255; `restDataSource[settings.paginationType] is present`;
- `hasMoreRowsWhenValue` — `<STRING>`; Choose how to interpret the value of the response attribute referenced by the Has More Rows Selector.; Yes; `equals`; `<enum:[equals:"Equals", isNotNull:"Is Not Null"]>`; maxLength=4000; `restDataSource[settings.paginationType] is present` and `restDataSource[settings.hasMoreRowsSelector] is present`;
- `hasMoreRowsAttrValue` — `<STRING>`; &PRODUCT_NAME. assumes more rows being available, if the response attribute referenced by the Has More Rows Selector matches this value, case-insensitively.; Yes; `true`; —; maxLength=255; `restDataSource[settings.paginationType] is present` and `restDataSource[settings.hasMoreRowsSelector] is present` and `restDataSource[settings.hasMoreRowsWhenValue] = equals [explicit]`;
- `totalRowsSelector` — `<STRING>`; If the REST API returns the total amount of rows (across all pages) as part of the response, provide the selector to extract this attribute here. Specifying a Has More Rows Selector is not required\; it allows to display the total amount of rows in &PRODUCT_NAME. components, as long as data is not further filtered.; No; —; —; maxLength=255; `restDataSource[settings.paginationType] is present`;

### source

- `type` — `<STRING>`; —; Yes; —; `<enum:[http:"HTTP"]>`; —; —;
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
