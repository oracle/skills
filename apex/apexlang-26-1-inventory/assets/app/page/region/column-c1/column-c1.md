# column

- componentType: `column`
- identifierRequired: true
- identifierProperty: `columnName`
- appliesWhen: `region[identification.type] = interactiveReport`

## Properties

### identification (direct group)

- `columnName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=128; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[displayImage:"Display Image", displayImage:"Display Image", downloadBlob:"Download BLOB", downloadBlob:"Download BLOB", hidden:"Hidden", hidden:"Hidden", link:"Link", link:"Link", percentGraph:"Percent Graph", percentGraph:"Percent Graph", plainText:"Plain Text", plainText:"Plain Text", plainTextBasedOnLov:"Plain Text (based on List of Values)", plainTextBasedOnLov:"Plain Text (based on List of Values)", removeHtml:"Remove HTML", removeHtml:"Remove HTML", richText:"Rich Text", richText:"Rich Text", rowSelector:"Row Selector", rowSelector:"Row Selector", themeTemplateComponent/actions:"Actions", themeTemplateComponent/avatar:"Avatar", themeTemplateComponent/badge:"Badge", themeTemplateComponent/button:"Button", themeTemplateComponent/comments:"Comments", themeTemplateComponent/contentRow:"Content Row", themeTemplateComponent/mediaList:"Media List", themeTemplateComponent/metricCard:"Metric Card", themeTemplateComponent/timeline:"Timeline"]>`; —; —;

### rowSelection

- `enableMultiSelect` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[identification.type] = rowSelector`;
- `showSelectAll` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[identification.type] = rowSelector` and `column[rowSelection.enableMultiSelect] = true [explicit]`;
- `hideControl` — `<BOOLEAN>`; —; Yes; `false`; —; —; `column[identification.type] = rowSelector`;
- `currentSelectionPageItem` — `<STRING>`; —; No; —; —; maxLength=255, textCase=UPPER; `column[identification.type] = rowSelector`;

### heading

- `heading` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[identification.type] != rowSelector`;
- `alternativeLabel` — `<STRING>`; Enter the alternative label to use in dialogs and in various column heading placements.         Use an alternative label when the heading contains extra formatting, such as HTML tags, which do not display properly.; No; —; —; maxLength=4000; `column[identification.type] != rowSelector`;
- `alignment` — `<STRING>`; —; Yes; `start`; `<enum:[start:"start", center:"center", end:"end"]>`; —; `?`;

### singleRowView

- `useColumnHeading` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;
- `label` — `<STRING>`; —; Yes; —; —; maxLength=4000; `?` and `column[singleRowView.useColumnHeading] = false [explicit]`;

### lov

- `lov` — `<@lov>`; —; Yes; —; —; lovType=COMPONENT; `column[identification.type] = plainTextBasedOnLov`;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; `column[identification.type] != rowSelector`;
- `columnAlignment` — `<STRING>`; —; Yes; `start`; `<enum:[start:"start", center:"center", end:"end"]>`; —; `?`;
- `group` — `<@columnGroup>`; —; No; —; —; lovType=COMPONENT; `?`;

### accessibility

- `valueIdentifiesRow` — `<BOOLEAN>`; —; Yes; `false`; —; —; `?`;
- `imageDescription` — `<STRING>`; —; No; —; —; maxLength=255; `column[identification.type] = displayImage`;

### settings

- `format` — `<STRING>`; —; Yes; `markdown`; `<enum:[html:"HTML", markdown:"Markdown"]>`; —; `column[identification.type] = richText`;

### appearance

- `cssClasses` — `<STRING>`; Enter CSS classes to apply to each cell in this column. You may add multiple classes by separating them with spaces.; No; —; —; acceptsArray, maxLength=255; `column[identification.type] != hidden`;
- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; `column[identification.type] = plainText` or `column[identification.type] = link` or `column[identification.type] = removeHtml`;
- `backgroundColor` — `<STRING>`; —; No; —; —; maxLength=255; `column[identification.type] = percentGraph`;
- `foregroundColor` — `<STRING>`; —; No; —; —; maxLength=255; `column[identification.type] = percentGraph`;
- `barWidth` — `<INTEGER>`; —; No; —; —; —; `column[identification.type] = percentGraph`;
- `viewFileAs` — `<STRING>`; —; Yes; `attachment`; `<enum:[attachment:"Attachment", inline:"Inline"]>`; —; `column[identification.type] = downloadBlob`;
- `downloadText` — `<STRING>`; —; No; —; —; maxLength=255; `column[identification.type] = downloadBlob`;

### blobAttributes

- `tableOwner` — `<STRING>`; —; No; —; —; —; `column[identification.type] = displayImage` or `column[identification.type] = downloadBlob`;
- `tableName` — `<STRING>`; —; Yes; —; —; —; `column[identification.type] = displayImage` or `column[identification.type] = downloadBlob`;
- `blobColumn` — `<STRING>`; —; Yes; —; —; —; `column[identification.type] = displayImage` or `column[identification.type] = downloadBlob`;
- `primaryKeyColumn1` — `<STRING>`; —; Yes; —; —; —; `column[identification.type] = displayImage` or `column[identification.type] = downloadBlob`;
- `primaryKeyColumn2` — `<STRING>`; —; No; —; —; —; `column[identification.type] = displayImage` or `column[identification.type] = downloadBlob`;
- `mimeTypeColumn` — `<STRING>`; —; No; —; —; —; `column[identification.type] = displayImage` or `column[identification.type] = downloadBlob`;
- `filenameColumn` — `<STRING>`; —; No; —; —; —; `column[identification.type] = displayImage` or `column[identification.type] = downloadBlob`;
- `lastUpdatedColumn` — `<STRING>`; —; No; —; —; —; `column[identification.type] = displayImage` or `column[identification.type] = downloadBlob`;
- `charSetColumn` — `<STRING>`; —; No; —; —; —; `column[identification.type] = downloadBlob`;

### link

- `target` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `column[identification.type] = percentGraph` or `column[identification.type] = plainTextBasedOnLov`;
- `target` — `<COMPLEX>`; —; Yes; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `column[identification.type] = link`;
- `linkText` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[link.target] is present` and (`column[identification.type] = percentGraph` or `column[identification.type] = plainTextBasedOnLov` or `column[identification.type] = link`);
- `linkAttributes` — `<STRING>`; —; No; —; —; maxLength=4000; `column[link.target] is present` and (`column[identification.type] = percentGraph` or `column[identification.type] = plainTextBasedOnLov` or `column[identification.type] = link`);

### columnFormatting

- `htmlExpression` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `column[identification.type] = plainText` or `column[identification.type] = plainTextBasedOnLov`;

### source

- `primaryKey` — `<BOOLEAN>`; —; Yes; `false`; —; —; `column[identification.type] != rowSelector`;
- `dataType` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `availableOnClient` — `<BOOLEAN>`; —; Yes; `false`; —; —; `column[identification.type] != rowSelector` and `column[source.primaryKey] = false [explicit]` and `?`;
- `valueProtected` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[identification.type] != rowSelector` and `column[source.primaryKey] = false [explicit]` and `?` and `column[source.availableOnClient] = true [explicit]`;
- `timezoneAware` — `<STRING>`; —; Yes; `N`; —; —; `column[source.dataType] = DATE`;

### columnFilter

- `type` — `<STRING>`; —; Yes; `defaultBasedOnColumnType`; `<enum:[none:"None", defaultBasedOnColumnType:"Default Based on Column Type", definedLovExactMatch:"Use Defined List of Values to Filter Exact Match", definedLovWordContains:"Use Defined List of Values to Filter Word Contains", namedLovExactMatch:"Use Named List of Values to Filter Exact Match", namedLovWordContains:"Use Named List of Values to Filter Word Contains"]>`; —; `?`;
- `namedLov` — `<@lov>`; —; Yes; —; —; lovType=COMPONENT; `?` and (`column[columnFilter.type] = namedLovExactMatch [explicit]` or `column[columnFilter.type] = namedLovWordContains [explicit]`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; (`column[columnFilter.type] = definedLovExactMatch [explicit]` or `column[columnFilter.type] = definedLovWordContains [explicit]`) and (`?` or `column[identification.type] = plainTextBasedOnLov`);
- `dateRanges` — `<STRING>`; —; Yes; `all`; `<enum:[all:"All", past:"Past", future:"Future"]>`; —; `column[source.dataType] = DATE` and `?` and `column[columnFilter.type] = defaultBasedOnColumnType [explicit]`;
- `type` — `<STRING>`; —; Yes; `namedLovExactMatch`; `<enum:[none:"None", defaultBasedOnColumnType:"Default Based on Column Type", definedLovExactMatch:"Use Defined List of Values to Filter Exact Match", definedLovWordContains:"Use Defined List of Values to Filter Word Contains", namedLovExactMatch:"Use Named List of Values to Filter Exact Match", namedLovWordContains:"Use Named List of Values to Filter Word Contains"]>`; —; `column[identification.type] = plainTextBasedOnLov`;

### advanced

- `htmlDomId` — `<STRING>`; Enter the DOM ID for the column. If defined, the DOM ID is used as the ID for the corresponding table header (TH) cell, and as the HEADERS value for corresponding table data (TD) cells. The DOM ID can be useful when developing custom JavaScript behavior, or custom style for the column. If the DOM ID is not defined, the table generates an internal ID for these attribute values.; No; —; —; maxLength=255, metadataValidation=`{"regExp":"^[^:/,+?^'\" \t\n\r]+$","error":{"en":"Value can not contain whitespace, comma, single quote, double quote or characters :, /, +,?, ^"}}`; `column[identification.type] != rowSelector`;
- `endUserAlias` — `<STRING>`; —; No; —; —; maxLength=10, textCase=UPPER, metadataValidation=`{"regExp":"^[ABCDEFGHIJKLMNOPQRSTUVWXYZ]{1,2}$","error":{"en":"Alias is invalid. Must be up to two alphabetic uppercase characters."}}`; —;

### genAI

- `columnContext` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `attributes[genAI.naturalLanguageSupport] = true [explicit]`;
- `referenceDataType` — `<STRING>`; —; No; —; `<enum:[sharedComponent:"Shared Component", sqlQuery:"SQL Query", staticValues:"Static Values"]>`; —; `attributes[genAI.naturalLanguageSupport] = true [explicit]`;
- `lov` — `<@lov>`; —; Yes; —; —; lovType=COMPONENT; `attributes[genAI.naturalLanguageSupport] = true [explicit]` and `column[genAI.referenceDataType] = sharedComponent`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `attributes[genAI.naturalLanguageSupport] = true [explicit]` and `column[genAI.referenceDataType] = sqlQuery`;
- `staticValues` — `<STRING>`; —; Yes; `STATIC:Display1\;Return1,Display2\;Return2`; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[genAI.naturalLanguageSupport] = true [explicit]` and `column[genAI.referenceDataType] = staticValues`;

### enableUsersTo

- `hide` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;
- `sort` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;
- `filter` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;
- `highlight` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;
- `controlBreak` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;
- `aggregate` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;
- `compute` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;
- `chart` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;
- `groupBy` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;
- `pivot` — `<BOOLEAN>`; —; Yes; `true`; —; —; `?`;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `column[serverSideCondition.type] = rowsReturned` or `column[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `column[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `column[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `column[serverSideCondition.type] = functionBody` and `column[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `column[serverSideCondition.type] = functionBody` and `column[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[serverSideCondition.type] = request=Value` or `column[serverSideCondition.type] = request!=Value` or `column[serverSideCondition.type] = requestIsContainedInValue` or `column[serverSideCondition.type] = requestIsNotContainedInValue` or `column[serverSideCondition.type] = currentLanguageIsContainedInValue` or `column[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `column[serverSideCondition.type] = currentLanguage!=value` or `column[serverSideCondition.type] = currentLanguage=value` or `column[serverSideCondition.type] = cgiEnvDadName=value` or `column[serverSideCondition.type] = cgiEnvDadName!=value` or `column[serverSideCondition.type] = cgiEnvServerName=value` or `column[serverSideCondition.type] = cgiEnvServerName!=value` or `column[serverSideCondition.type] = cgiEnvHttpHost=value` or `column[serverSideCondition.type] = cgiEnvHttpHost!=value` or `column[serverSideCondition.type] = item=value` or `column[serverSideCondition.type] = item!=value` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `column[serverSideCondition.type] = textIsContainedInValue` or `column[serverSideCondition.type] = textIsNotContainedInValue` or `column[serverSideCondition.type] = text=value` or `column[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `column[serverSideCondition.type] = item=value` or `column[serverSideCondition.type] = item!=value` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `column[serverSideCondition.type] = itemIsNull` or `column[serverSideCondition.type] = itemIsNotNull` or `column[serverSideCondition.type] = itemIsZero` or `column[serverSideCondition.type] = itemIsNotZero` or `column[serverSideCondition.type] = itemIsNullOrZero` or `column[serverSideCondition.type] = itemIsNotNullAndNotZero` or `column[serverSideCondition.type] = itemContainsNoSpaces` or `column[serverSideCondition.type] = itemIsNumeric` or `column[serverSideCondition.type] = itemIsNotNumeric` or `column[serverSideCondition.type] = itemIsAlphanumeric` or `column[serverSideCondition.type] = itemIsInColonDelimitedList` or `column[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `column[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `column[serverSideCondition.type] = userPreference=value` or `column[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `column[serverSideCondition.type] = currentPage=page` or `column[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `column[serverSideCondition.type] = currentPageInList` or `column[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[serverSideCondition.type] = textIsContainedInItem` or `column[serverSideCondition.type] = textIsContainedInValue` or `column[serverSideCondition.type] = textIsNotContainedInValue` or `column[serverSideCondition.type] = text=value` or `column[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `column[serverSideCondition.type] = itemIsInColonDelimitedList` or `column[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;
- `escapeSpecialChars` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[identification.type] = plainText` or `column[identification.type] = link` or `column[identification.type] = hidden`;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `?`;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
