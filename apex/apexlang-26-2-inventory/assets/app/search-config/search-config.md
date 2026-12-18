# searchConfig

- componentType: `searchConfig`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/search-configs/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Display Name for this Search Configuration.; Yes; —; —; maxLength=255; —;
- `searchQueryPrefix` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; `simple`; `<enum:[simple:"Simple (APEX Data Source)", vector:"Oracle AI Vector Search", text:"Oracle Text (Manual)", ubiquitous:"Oracle Ubiquitous Search", apexList:"APEX List"]>`; —; —;

### source

- `list` — `<@list>`; —; Yes; —; —; lovType=COMPONENT; `searchConfig[identification.type] = apexList [explicit]`;
- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL", restSource:"REST Source", jsonDualityView:"JSON Duality View", jsonSource:"JSON Source", sampleData:"Sample Data"]>`; —; `searchConfig[identification.type] = simple [explicit]`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.location] = restEnabledSql [explicit]`;
- `sampleData` — `<STRING>`; —; Yes; —; `<enum:[employees:"Employees", tasks:"Tasks", products:"Products", projects:"Projects"]>`; —; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.location] = sampleData [explicit]`;
- `type` — `<STRING>`; —; Yes; `tableView`; `<enum:[tableView:"Table / View", sqlQuery:"SQL Query", functionBody:"Function Body returning SQL Query", propertyGraph:"Property Graph"]>`; —; `searchConfig[identification.type] = simple [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`);
- `tableOwner` — `<STRING>`; —; No; —; —; —; `searchConfig[source.type] = tableView [explicit]` and (`searchConfig[identification.type] = simple [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`) or `searchConfig[identification.type] = text [explicit]` or `searchConfig[identification.type] = vector [explicit]`);
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.type] = tableView [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`);
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; `searchConfig[source.type] = tableView [explicit]` and (`searchConfig[identification.type] = simple [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`) or (`searchConfig[identification.type] = text [explicit]` or `searchConfig[identification.type] = vector [explicit]`) and `searchConfig[source.tableName] is present`) or `searchConfig[source.type] = propertyGraph [explicit]` and `searchConfig[identification.type] = simple [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`);
- `graphOwner` — `<STRING>`; —; No; —; —; —; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.type] = propertyGraph [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`);
- `graphName` — `<STRING>`; —; Yes; —; —; —; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.type] = propertyGraph [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`);
- `matchClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.type] = propertyGraph [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`);
- `columnsClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.type] = propertyGraph [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `searchConfig[source.type] = sqlQuery [explicit]` and (`searchConfig[identification.type] = simple [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`) or `searchConfig[identification.type] = vector [explicit]`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.type] = functionBody [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.type] = functionBody [explicit]` and `searchConfig[source.language] = plsql [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.type] = functionBody [explicit]` and `searchConfig[source.language] = javaScript-mle [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]`);
- `restSource` — `<@restDataSource>`; —; Yes; —; —; lovType=COMPONENT; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.location] = restSource [explicit]`;
- `tableName` — `<STRING>`; —; Yes; —; —; —; `searchConfig[source.type] = tableView [explicit]` and (`searchConfig[identification.type] = text [explicit]` or `searchConfig[identification.type] = vector [explicit]`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `searchConfig[identification.type] = text [explicit]` and `searchConfig[source.type] = sqlQuery [explicit]`;
- `oracleTextIndexColumn` — `<STRING>`; —; Yes; —; —; —; `searchConfig[identification.type] = text [explicit]`;
- `searchIndexOwner` — `<STRING>`; —; No; —; —; —; `searchConfig[identification.type] = ubiquitous [explicit]`;
- `searchIndexName` — `<STRING>`; —; No; —; —; —; `searchConfig[identification.type] = ubiquitous [explicit]`;
- `searchSourceOwner` — `<STRING>`; —; No; —; —; —; `searchConfig[identification.type] = ubiquitous [explicit]`;
- `searchSourceName` — `<STRING>`; —; Yes; —; —; —; `searchConfig[identification.type] = ubiquitous [explicit]`;
- `jsonDualityView` — `<@jsonDualityView>`; —; Yes; —; —; lovType=COMPONENT; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.location] = jsonDualityView [explicit]`;
- `jsonSource` — `<@jsonSource>`; —; Yes; —; —; lovType=COMPONENT; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.location] = jsonSource [explicit]`;
- `optimizerHint` — `<STRING>`; —; No; —; —; maxLength=255; `searchConfig[identification.type] = simple [explicit]` and (`searchConfig[source.location] = localDatabase [explicit]` or `searchConfig[source.location] = restEnabledSql [explicit]` or `searchConfig[source.location] = restSource [explicit]` or `searchConfig[source.location] = jsonDualityView [explicit]` or `searchConfig[source.location] = jsonSource [explicit]`);
- `searchableColumns` — `<STRING>`; —; No; —; —; acceptsArray; `searchConfig[identification.type] = simple [explicit]`;
- `restSourceQueryFunction` — `<STRING>`; —; No; —; —; —; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.location] = restSource [explicit]`;
- `type` — `<STRING>`; —; Yes; `tableView`; `<enum:[tableView:"Table / View", sqlQuery:"SQL Query"]>`; —; `searchConfig[identification.type] = text [explicit]` or `searchConfig[identification.type] = vector [explicit]`;

### dataProfile

- `nestedRows` — `<@dataProfileColumn>`; —; No; —; —; lovType=COMPONENT; `searchConfig[identification.type] = simple [explicit]` and (`searchConfig[source.location] = restSource [explicit]` or `searchConfig[source.location] = jsonDualityView [explicit]` or `searchConfig[source.location] = jsonSource [explicit]`);

### externalFilter

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.location] = restSource [explicit]` and `searchConfig[source.restSource] is present`;
- `filter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[source.location] = restSource [explicit]` and `searchConfig[source.restSource] is present` and `searchConfig[externalFilter.enabled] = true [explicit]`;

### localPostProcessing

- `type` — `<STRING>`; —; No; —; `<enum:[whereOrderByClause:"Where/Order By Clause", sqlQuery:"SQL Query", plsqlFunctionBody:"PL/SQL Function Body returning SQL Query"]>`; —; `searchConfig[identification.type] = simple [explicit]` and (`searchConfig[source.location] = restSource [explicit]` and `searchConfig[source.restSource] is present` or `searchConfig[source.location] = jsonDualityView [explicit]` and `searchConfig[source.jsonDualityView] is present` or `searchConfig[source.location] = jsonSource [explicit]` and `searchConfig[source.jsonSource] is present`);
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[localPostProcessing.type] = whereOrderByClause` and (`searchConfig[source.location] = restSource [explicit]` and `searchConfig[source.restSource] is present` or `searchConfig[source.location] = jsonDualityView [explicit]` and `searchConfig[source.jsonDualityView] is present` or `searchConfig[source.location] = jsonSource [explicit]` and `searchConfig[source.jsonSource] is present`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[localPostProcessing.type] = sqlQuery` and (`searchConfig[source.location] = restSource [explicit]` and `searchConfig[source.restSource] is present` or `searchConfig[source.location] = jsonDualityView [explicit]` and `searchConfig[source.jsonDualityView] is present` or `searchConfig[source.location] = jsonSource [explicit]` and `searchConfig[source.jsonSource] is present`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[localPostProcessing.type] = plsqlFunctionBody` and (`searchConfig[source.location] = restSource [explicit]` and `searchConfig[source.restSource] is present` or `searchConfig[source.location] = jsonDualityView [explicit]` and `searchConfig[source.jsonDualityView] is present` or `searchConfig[source.location] = jsonSource [explicit]` and `searchConfig[source.jsonSource] is present`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[localPostProcessing.type] = plsqlFunctionBody` and `searchConfig[localPostProcessing.language] = plsql [explicit]` and (`searchConfig[source.location] = restSource [explicit]` and `searchConfig[source.restSource] is present` or `searchConfig[source.location] = jsonDualityView [explicit]` and `searchConfig[source.jsonDualityView] is present` or `searchConfig[source.location] = jsonSource [explicit]` and `searchConfig[source.jsonSource] is present`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `searchConfig[identification.type] = simple [explicit]` and `searchConfig[localPostProcessing.type] = plsqlFunctionBody` and `searchConfig[localPostProcessing.language] = javaScript-mle [explicit]` and (`searchConfig[source.location] = restSource [explicit]` and `searchConfig[source.restSource] is present` or `searchConfig[source.location] = jsonDualityView [explicit]` and `searchConfig[source.jsonDualityView] is present` or `searchConfig[source.location] = jsonSource [explicit]` and `searchConfig[source.jsonSource] is present`);

### rowSearch

- `textQueryFunction` — `<STRING>`; —; No; —; `<enum:[searchEngine:"Search Engine", expertSearch:"Expert Search", custom:"Custom"]>`; —; `searchConfig[identification.type] = text [explicit]` or `searchConfig[identification.type] = ubiquitous [explicit]`;
- `customFunctionName` — `<STRING>`; —; Yes; —; —; maxLength=255; `searchConfig[rowSearch.textQueryFunction] = custom` and (`searchConfig[identification.type] = text [explicit]` or `searchConfig[identification.type] = ubiquitous [explicit]`);

### vectorAttributes

- `provider` — `<@vectorProvider>`; —; Yes; —; —; lovType=COMPONENT; `searchConfig[identification.type] = vector [explicit]`;
- `columnName` — `<STRING>`; —; Yes; —; —; maxLength=128; `searchConfig[identification.type] = vector [explicit]`;
- `searchType` — `<STRING>`; —; Yes; `exact`; `<enum:[exact:"Exact", approx:"Approx"]>`; —; `searchConfig[identification.type] = vector [explicit]`;
- `distanceMetric` — `<STRING>`; —; Yes; `cosine`; `<enum:[cosine:"Cosine", dot:"Dot", euclidean:"Euclidean", euclideanSquared:"Euclidean Squared", hamming:"Hamming", manhattan:"Manhattan"]>`; —; `searchConfig[identification.type] = vector [explicit]`;
- `targetAccuracy` — `<INTEGER>`; —; Yes; `85`; —; —; `searchConfig[identification.type] = vector [explicit]` and `searchConfig[vectorAttributes.searchType] = approx [explicit]`;

### orderBy

- `orderByClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; `searchConfig[identification.type] != vector [explicit]`;

### columnMapping

- `primaryKey1Column` — `<STRING>`; —; Yes; —; —; —; —;
- `primaryKey2Column` — `<STRING>`; —; No; —; —; —; —;
- `titleColumn` — `<STRING>`; —; Yes; —; —; —; —;
- `subtitleColumn` — `<STRING>`; —; No; —; —; —; —;
- `descriptionColumn` — `<STRING>`; —; No; —; —; —; —;
- `badgeColumn` — `<STRING>`; —; No; —; —; —; —;
- `mimeTypeColumn` — `<STRING>`; —; No; —; —; —; `searchConfig[iconAndBadge.iconSource] = imageBlobColumn` and `searchConfig[iconAndBadge.imageColumn] is present`;
- `lastModifiedColumn` — `<STRING>`; —; No; —; —; —; —;
- `customColumn1` — `<STRING>`; —; No; —; —; —; —;
- `customColumn2` — `<STRING>`; —; No; —; —; —; —;
- `customColumn3` — `<STRING>`; —; No; —; —; —; —;
- `scoreColumn` — `<STRING>`; —; No; —; —; —; —;

### link

- `type` — `<STRING>`; Select the action to be performed when an entry in the result list is clicked.; No; —; `<enum:[redirectThisApp:"Redirect to Page in this Application", redirectOtherApp:"Redirect to Page in a different Application", redirectUrl:"Redirect to URL", redirectUrlReturnedByFirstCol:"Redirect to URL returned by First Column"]>`; deprecatedValues=redirectUrlReturnedByFirstCol; —;
- `target` — `<COMPLEX>`; —; Yes; —; —; complexFields={page:STRING [optional, maxLength=80], items:KEY-VALUES<STRING,STRING> [optional], clearCache:STRING [optional, maxLength=80, multiValueDelimiter=,], action:STRING [optional, values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional, maxLength=275], anchor:STRING [optional, maxLength=80], session:STRING [required, default=&SESSION., maxLength=80], debug:STRING [required, default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required, default=false], otherArgs:STRING [optional, maxLength=4000]}; `searchConfig[link.type] = redirectThisApp` or `searchConfig[link.type] = redirectOtherApp`;
- `targetUrl` — `<STRING>`; —; Yes; —; —; maxLength=4000; `searchConfig[link.type] = redirectUrl`;

### iconAndBadge

- `iconSource` — `<STRING>`; —; No; —; `<enum:[initials:"Initials", iconClass:"Icon Class", iconClassColumn:"Icon Class Column", imageUrl:"Image URL", imageBlobColumn:"Image BLOB Column"]>`; —; —;
- `iconColumn` — `<STRING>`; —; Yes; —; —; —; `searchConfig[iconAndBadge.iconSource] = iconClassColumn`;
- `imageColumn` — `<STRING>`; —; Yes; —; —; —; `searchConfig[iconAndBadge.iconSource] = imageBlobColumn`;
- `imageUrl` — `<STRING>`; —; Yes; —; —; maxLength=4000; `searchConfig[iconAndBadge.iconSource] = imageUrl`;
- `iconCssClasses` — `<STRING>`; —; No; —; —; maxLength=255; `searchConfig[iconAndBadge.iconSource] = iconClass`;

### columnFormatting

- `htmlExpression` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### appearance

- `cssClasses` — `<STRING>`; Enter the CSS Classes to be applied to each result. In row templates, this value will be available as the RESULT_CSS_CLASSES substitution.; No; —; —; acceptsArray, maxLength=255; —;
- `maxVectorDistance` — `<INTEGER>`; —; No; —; —; —; `searchConfig[identification.type] = vector [explicit]`;

### performance

- `maxRowsToReturn` — `<INTEGER>`; —; No; —; —; —; —;

### messages

- `whenNoDataFound` — `<STRING>`; The message to return when no results have been found for this search configuration.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; Static ID for this search configuration. The static ID is used when using the search configuration in a programmatic context, with the APEX_SEARCH package.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `searchConfig[serverSideCondition.type] = rowsReturned` or `searchConfig[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `searchConfig[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `searchConfig[serverSideCondition.type] = expression` and `searchConfig[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `searchConfig[serverSideCondition.type] = expression` and `searchConfig[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `searchConfig[serverSideCondition.type] = expression` and `searchConfig[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `searchConfig[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `searchConfig[serverSideCondition.type] = functionBody` and `searchConfig[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `searchConfig[serverSideCondition.type] = functionBody` and `searchConfig[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `searchConfig[serverSideCondition.type] = request=Value` or `searchConfig[serverSideCondition.type] = request!=Value` or `searchConfig[serverSideCondition.type] = requestIsContainedInValue` or `searchConfig[serverSideCondition.type] = requestIsNotContainedInValue` or `searchConfig[serverSideCondition.type] = currentLanguageIsContainedInValue` or `searchConfig[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `searchConfig[serverSideCondition.type] = currentLanguage!=value` or `searchConfig[serverSideCondition.type] = currentLanguage=value` or `searchConfig[serverSideCondition.type] = cgiEnvDadName=value` or `searchConfig[serverSideCondition.type] = cgiEnvDadName!=value` or `searchConfig[serverSideCondition.type] = cgiEnvServerName=value` or `searchConfig[serverSideCondition.type] = cgiEnvServerName!=value` or `searchConfig[serverSideCondition.type] = cgiEnvHttpHost=value` or `searchConfig[serverSideCondition.type] = cgiEnvHttpHost!=value` or `searchConfig[serverSideCondition.type] = item=value` or `searchConfig[serverSideCondition.type] = item!=value` or `searchConfig[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `searchConfig[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `searchConfig[serverSideCondition.type] = textIsContainedInValue` or `searchConfig[serverSideCondition.type] = textIsNotContainedInValue` or `searchConfig[serverSideCondition.type] = text=value` or `searchConfig[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `searchConfig[serverSideCondition.type] = item=value` or `searchConfig[serverSideCondition.type] = item!=value` or `searchConfig[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `searchConfig[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `searchConfig[serverSideCondition.type] = itemIsNull` or `searchConfig[serverSideCondition.type] = itemIsNotNull` or `searchConfig[serverSideCondition.type] = itemIsZero` or `searchConfig[serverSideCondition.type] = itemIsNotZero` or `searchConfig[serverSideCondition.type] = itemIsNullOrZero` or `searchConfig[serverSideCondition.type] = itemIsNotNullAndNotZero` or `searchConfig[serverSideCondition.type] = itemContainsNoSpaces` or `searchConfig[serverSideCondition.type] = itemIsNumeric` or `searchConfig[serverSideCondition.type] = itemIsNotNumeric` or `searchConfig[serverSideCondition.type] = itemIsAlphanumeric` or `searchConfig[serverSideCondition.type] = itemIsInColonDelimitedList` or `searchConfig[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `searchConfig[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `searchConfig[serverSideCondition.type] = userPreference=value` or `searchConfig[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `searchConfig[serverSideCondition.type] = currentPage=page` or `searchConfig[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `searchConfig[serverSideCondition.type] = currentPageInList` or `searchConfig[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `searchConfig[serverSideCondition.type] = textIsContainedInItem` or `searchConfig[serverSideCondition.type] = textIsContainedInValue` or `searchConfig[serverSideCondition.type] = textIsNotContainedInValue` or `searchConfig[serverSideCondition.type] = text=value` or `searchConfig[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `searchConfig[serverSideCondition.type] = itemIsInColonDelimitedList` or `searchConfig[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### subscription

- `master` — `<@searchConfig>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
