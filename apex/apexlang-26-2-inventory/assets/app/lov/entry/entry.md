# entry

- componentType: `entry`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `lov[source.location] = staticValues`

## Properties

### entry (direct group)

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `display` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `return` — `<STRING>`; —; Yes; —; —; maxLength=4000; —;
- `quickPickRank` — `<INTEGER>`; —; No; —; —; —; —;

### globalization

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; Enter a unique Static ID to identify this component in API calls or refer to it in application export files. If you change the Static ID, dependent components will retain their references, but any existing API calls using the old ID must be updated manually.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `entry[serverSideCondition.type] = rowsReturned` or `entry[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `entry[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `entry[serverSideCondition.type] = expression` and `entry[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `entry[serverSideCondition.type] = expression` and `entry[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `entry[serverSideCondition.type] = expression` and `entry[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `entry[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `entry[serverSideCondition.type] = functionBody` and `entry[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `entry[serverSideCondition.type] = functionBody` and `entry[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `entry[serverSideCondition.type] = request=Value` or `entry[serverSideCondition.type] = request!=Value` or `entry[serverSideCondition.type] = requestIsContainedInValue` or `entry[serverSideCondition.type] = requestIsNotContainedInValue` or `entry[serverSideCondition.type] = currentLanguageIsContainedInValue` or `entry[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `entry[serverSideCondition.type] = currentLanguage!=value` or `entry[serverSideCondition.type] = currentLanguage=value` or `entry[serverSideCondition.type] = cgiEnvDadName=value` or `entry[serverSideCondition.type] = cgiEnvDadName!=value` or `entry[serverSideCondition.type] = cgiEnvServerName=value` or `entry[serverSideCondition.type] = cgiEnvServerName!=value` or `entry[serverSideCondition.type] = cgiEnvHttpHost=value` or `entry[serverSideCondition.type] = cgiEnvHttpHost!=value` or `entry[serverSideCondition.type] = item=value` or `entry[serverSideCondition.type] = item!=value` or `entry[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `entry[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `entry[serverSideCondition.type] = textIsContainedInValue` or `entry[serverSideCondition.type] = textIsNotContainedInValue` or `entry[serverSideCondition.type] = text=value` or `entry[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `entry[serverSideCondition.type] = item=value` or `entry[serverSideCondition.type] = item!=value` or `entry[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `entry[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `entry[serverSideCondition.type] = itemIsNull` or `entry[serverSideCondition.type] = itemIsNotNull` or `entry[serverSideCondition.type] = itemIsZero` or `entry[serverSideCondition.type] = itemIsNotZero` or `entry[serverSideCondition.type] = itemIsNullOrZero` or `entry[serverSideCondition.type] = itemIsNotNullAndNotZero` or `entry[serverSideCondition.type] = itemContainsNoSpaces` or `entry[serverSideCondition.type] = itemIsNumeric` or `entry[serverSideCondition.type] = itemIsNotNumeric` or `entry[serverSideCondition.type] = itemIsAlphanumeric` or `entry[serverSideCondition.type] = itemIsInColonDelimitedList` or `entry[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `entry[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `entry[serverSideCondition.type] = userPreference=value` or `entry[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `entry[serverSideCondition.type] = currentPage=page` or `entry[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `entry[serverSideCondition.type] = currentPageInList` or `entry[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `entry[serverSideCondition.type] = textIsContainedInItem` or `entry[serverSideCondition.type] = textIsContainedInValue` or `entry[serverSideCondition.type] = textIsNotContainedInValue` or `entry[serverSideCondition.type] = text=value` or `entry[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `entry[serverSideCondition.type] = itemIsInColonDelimitedList` or `entry[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
