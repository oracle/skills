# appComputation

- componentType: `appComputation`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/app-computations.apx`

## Properties

### identification (direct group)

- `itemName` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `point` — `<STRING>`; —; Yes; `newSession`; `<enum:[newSession:"New Session", afterAuthentication:"After Authentication", beforeHeader:"Before Header", afterHeader:"After Header", beforeRegions:"Before Regions", afterRegions:"After Regions", beforeFooter:"Before Footer", afterFooter:"After Footer", afterSubmit:"After Submit"]>`; —; —;

### computation

- `type` — `<STRING>`; —; Yes; `staticValue`; `<enum:[staticValue:"Static Value", item:"Item", sqlQuerySingleValue:"SQL Query (return single value)", sqlQueryMultipleValues:"SQL Query (return multiple values)", expression:"Expression", functionBody:"Function Body", preference:"Preference"]>`; —; —;
- `staticValue` — `<STRING>`; —; No; —; —; maxLength=4000; `appComputation[computation.type] = staticValue [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `appComputation[computation.type] = sqlQuerySingleValue [explicit]` or `appComputation[computation.type] = sqlQueryMultipleValues [explicit]`;
- `computationProcessed` — `<STRING>`; —; No; —; `<enum:[newSession:"New Session", replaceExisting:"Replace Existing", addToExisting:"Add To Existing", raiseErrorOnReplace:"Raise Error On Replace", replaceNullValues:"Replace Null Values"]>`; —; —;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `appComputation[computation.type] = expression [explicit]`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `appComputation[computation.type] = expression [explicit]` and `appComputation[computation.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `appComputation[computation.type] = expression [explicit]` and `appComputation[computation.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `appComputation[computation.type] = expression [explicit]` and `appComputation[computation.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `appComputation[computation.type] = functionBody [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `appComputation[computation.type] = functionBody [explicit]` and `appComputation[computation.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `appComputation[computation.type] = functionBody [explicit]` and `appComputation[computation.language] = javaScript-mle [explicit]`;
- `itemName` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `appComputation[computation.type] = item [explicit]`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000; `appComputation[computation.type] = preference [explicit]`;

### error

- `errorMessage` — `<STRING>`; Enter an error message that displays if this computation fails.     Use #SQLERRM# as a substitution string for the SQL error message resulting from a failed computation.     Computations are designed to always succeed, and only fail due to unanticipated errors.     It is not advisable to implement a computation that regularly fails and acts as a pseudo-validation utilizing this error message.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `appComputation[serverSideCondition.type] = rowsReturned` or `appComputation[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `appComputation[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `appComputation[serverSideCondition.type] = expression` and `appComputation[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `appComputation[serverSideCondition.type] = expression` and `appComputation[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `appComputation[serverSideCondition.type] = expression` and `appComputation[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `appComputation[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `appComputation[serverSideCondition.type] = functionBody` and `appComputation[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `appComputation[serverSideCondition.type] = functionBody` and `appComputation[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `appComputation[serverSideCondition.type] = request=Value` or `appComputation[serverSideCondition.type] = request!=Value` or `appComputation[serverSideCondition.type] = requestIsContainedInValue` or `appComputation[serverSideCondition.type] = requestIsNotContainedInValue` or `appComputation[serverSideCondition.type] = currentLanguageIsContainedInValue` or `appComputation[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `appComputation[serverSideCondition.type] = currentLanguage!=value` or `appComputation[serverSideCondition.type] = currentLanguage=value` or `appComputation[serverSideCondition.type] = cgiEnvDadName=value` or `appComputation[serverSideCondition.type] = cgiEnvDadName!=value` or `appComputation[serverSideCondition.type] = cgiEnvServerName=value` or `appComputation[serverSideCondition.type] = cgiEnvServerName!=value` or `appComputation[serverSideCondition.type] = cgiEnvHttpHost=value` or `appComputation[serverSideCondition.type] = cgiEnvHttpHost!=value` or `appComputation[serverSideCondition.type] = item=value` or `appComputation[serverSideCondition.type] = item!=value` or `appComputation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `appComputation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `appComputation[serverSideCondition.type] = textIsContainedInValue` or `appComputation[serverSideCondition.type] = textIsNotContainedInValue` or `appComputation[serverSideCondition.type] = text=value` or `appComputation[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `appComputation[serverSideCondition.type] = item=value` or `appComputation[serverSideCondition.type] = item!=value` or `appComputation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `appComputation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `appComputation[serverSideCondition.type] = itemIsNull` or `appComputation[serverSideCondition.type] = itemIsNotNull` or `appComputation[serverSideCondition.type] = itemIsZero` or `appComputation[serverSideCondition.type] = itemIsNotZero` or `appComputation[serverSideCondition.type] = itemIsNullOrZero` or `appComputation[serverSideCondition.type] = itemIsNotNullAndNotZero` or `appComputation[serverSideCondition.type] = itemContainsNoSpaces` or `appComputation[serverSideCondition.type] = itemIsNumeric` or `appComputation[serverSideCondition.type] = itemIsNotNumeric` or `appComputation[serverSideCondition.type] = itemIsAlphanumeric` or `appComputation[serverSideCondition.type] = itemIsInColonDelimitedList` or `appComputation[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `appComputation[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `appComputation[serverSideCondition.type] = userPreference=value` or `appComputation[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `appComputation[serverSideCondition.type] = currentPage=page` or `appComputation[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `appComputation[serverSideCondition.type] = currentPageInList` or `appComputation[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `appComputation[serverSideCondition.type] = textIsContainedInItem` or `appComputation[serverSideCondition.type] = textIsContainedInValue` or `appComputation[serverSideCondition.type] = textIsNotContainedInValue` or `appComputation[serverSideCondition.type] = text=value` or `appComputation[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `appComputation[serverSideCondition.type] = itemIsInColonDelimitedList` or `appComputation[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### subscription

- `master` — `<@appComputation>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
