# computation

- componentType: `computation`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `itemName` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `point` — `<STRING>`; —; Yes; `beforeRegions`; `<enum:[newSession:"New Session", beforeHeader:"Before Header", afterHeader:"After Header", beforeRegions:"Before Regions", afterRegions:"After Regions", beforeFooter:"Before Footer", afterFooter:"After Footer", afterSubmit:"After Submit"]>`; —; —;

### computation

- `type` — `<STRING>`; —; Yes; `sqlQuerySingleValue`; `<enum:[staticValue:"Static Value", item:"Item", sqlQuerySingleValue:"SQL Query (return single value)", sqlQueryMultipleValues:"SQL Query (return multiple values)", expression:"Expression", functionBody:"Function Body", preference:"Preference"]>`; —; —;
- `staticValue` — `<STRING>`; —; No; —; —; maxLength=4000; `computation[computation.type] = staticValue [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `computation[computation.type] = sqlQuerySingleValue [explicit]` or `computation[computation.type] = sqlQueryMultipleValues [explicit]`;
- `computationProcessed` — `<STRING>`; —; No; —; `<enum:[newSession:"New Session", replaceExisting:"Replace Existing", addToExisting:"Add To Existing", raiseErrorOnReplace:"Raise Error On Replace", replaceNullValues:"Replace Null Values"]>`; —; —;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `computation[computation.type] = expression [explicit]`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `computation[computation.type] = expression [explicit]` and `computation[computation.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `computation[computation.type] = expression [explicit]` and `computation[computation.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `computation[computation.type] = expression [explicit]` and `computation[computation.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `computation[computation.type] = functionBody [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `computation[computation.type] = functionBody [explicit]` and `computation[computation.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `computation[computation.type] = functionBody [explicit]` and `computation[computation.language] = javaScript-mle [explicit]`;
- `itemName` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `computation[computation.type] = item [explicit]`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000; `computation[computation.type] = preference [explicit]`;

### error

- `errorMessage` — `<STRING>`; Enter an error message that displays if this computation fails.     Use #SQLERRM# as a substitution string for the SQL error message resulting from a failed computation.     Computations are designed to always succeed, and only fail due to unanticipated errors.     It is not advisable to implement a computation that regularly fails and acts as a pseudo-validation utilizing this error message.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `computation[serverSideCondition.type] = rowsReturned` or `computation[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `computation[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `computation[serverSideCondition.type] = expression` and `computation[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `computation[serverSideCondition.type] = expression` and `computation[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `computation[serverSideCondition.type] = expression` and `computation[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `computation[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `computation[serverSideCondition.type] = functionBody` and `computation[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `computation[serverSideCondition.type] = functionBody` and `computation[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `computation[serverSideCondition.type] = request=Value` or `computation[serverSideCondition.type] = request!=Value` or `computation[serverSideCondition.type] = requestIsContainedInValue` or `computation[serverSideCondition.type] = requestIsNotContainedInValue` or `computation[serverSideCondition.type] = currentLanguageIsContainedInValue` or `computation[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `computation[serverSideCondition.type] = currentLanguage!=value` or `computation[serverSideCondition.type] = currentLanguage=value` or `computation[serverSideCondition.type] = cgiEnvDadName=value` or `computation[serverSideCondition.type] = cgiEnvDadName!=value` or `computation[serverSideCondition.type] = cgiEnvServerName=value` or `computation[serverSideCondition.type] = cgiEnvServerName!=value` or `computation[serverSideCondition.type] = cgiEnvHttpHost=value` or `computation[serverSideCondition.type] = cgiEnvHttpHost!=value` or `computation[serverSideCondition.type] = item=value` or `computation[serverSideCondition.type] = item!=value` or `computation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `computation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `computation[serverSideCondition.type] = textIsContainedInValue` or `computation[serverSideCondition.type] = textIsNotContainedInValue` or `computation[serverSideCondition.type] = text=value` or `computation[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `computation[serverSideCondition.type] = item=value` or `computation[serverSideCondition.type] = item!=value` or `computation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `computation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `computation[serverSideCondition.type] = itemIsNull` or `computation[serverSideCondition.type] = itemIsNotNull` or `computation[serverSideCondition.type] = itemIsZero` or `computation[serverSideCondition.type] = itemIsNotZero` or `computation[serverSideCondition.type] = itemIsNullOrZero` or `computation[serverSideCondition.type] = itemIsNotNullAndNotZero` or `computation[serverSideCondition.type] = itemContainsNoSpaces` or `computation[serverSideCondition.type] = itemIsNumeric` or `computation[serverSideCondition.type] = itemIsNotNumeric` or `computation[serverSideCondition.type] = itemIsAlphanumeric` or `computation[serverSideCondition.type] = itemIsInColonDelimitedList` or `computation[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `computation[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `computation[serverSideCondition.type] = userPreference=value` or `computation[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `computation[serverSideCondition.type] = currentPage=page` or `computation[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `computation[serverSideCondition.type] = currentPageInList` or `computation[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `computation[serverSideCondition.type] = textIsContainedInItem` or `computation[serverSideCondition.type] = textIsContainedInValue` or `computation[serverSideCondition.type] = textIsNotContainedInValue` or `computation[serverSideCondition.type] = text=value` or `computation[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `computation[serverSideCondition.type] = itemIsInColonDelimitedList` or `computation[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
