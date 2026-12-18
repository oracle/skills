# branch

- componentType: `branch`
- identifierRequired: false

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name of the branch for easy identification by developers.; No; —; —; maxLength=255; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `point` — `<STRING>`; —; Yes; `afterProcessing`; `<enum:[beforeHeader:"Before Header", afterSubmit:"After Submit", validating:"Validating", processing:"Processing", afterProcessing:"After Processing"]>`; —; —;

### behavior

- `type` — `<STRING>`; —; Yes; `pageOrUrl`; `<enum:[pageOrUrl:"Page or URL (Redirect)", urlIdentifiedByItem:"URL Identified by Item (Redirect)", functionReturningUrl:"Function Returning a URL (Redirect)", page:"Page (Show only)", pageIdentifiedByItem:"Page Identified by Item (Show only)", functionReturningPage:"Function Returning a Page (Show only)", plsqlProcedure:"PL/SQL procedure [Legacy]", pageProcessing:"Page Processing {not common}"]>`; —; —;
- `target` — `<COMPLEX>`; —; Yes; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=275], successMessage:BOOLEAN [required when type [present] in [thisApp, otherApp], default=true], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `branch[behavior.type] = pageOrUrl [explicit]`;
- `saveStateBeforeBranching` — `<BOOLEAN>`; —; Yes; `false`; —; —; `branch[behavior.type] = pageOrUrl [explicit]`;
- `pageNumber` — `<INTEGER>`; —; Yes; —; —; —; `branch[behavior.type] = page [explicit]` or `branch[behavior.type] = pageProcessing [explicit]`;
- `request` — `<STRING>`; —; No; —; —; maxLength=128; `branch[behavior.type] = pageProcessing [explicit]`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `branch[behavior.type] = pageIdentifiedByItem [explicit]` or `branch[behavior.type] = urlIdentifiedByItem [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `branch[behavior.type] = functionReturningPage [explicit]` or `branch[behavior.type] = functionReturningUrl [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `branch[behavior.language] = plsql [explicit]` and (`branch[behavior.type] = functionReturningPage [explicit]` or `branch[behavior.type] = functionReturningUrl [explicit]`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `branch[behavior.language] = javaScript-mle [explicit]` and (`branch[behavior.type] = functionReturningPage [explicit]` or `branch[behavior.type] = functionReturningUrl [explicit]`);
- `plsqlCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `branch[behavior.type] = plsqlProcedure [explicit]`;

### serverSideCondition

- `whenButtonPressed` — `<@button>`; —; No; —; —; lovType=COMPONENT; —;
- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `branch[serverSideCondition.type] = rowsReturned` or `branch[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `branch[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `branch[serverSideCondition.type] = expression` and `branch[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `branch[serverSideCondition.type] = expression` and `branch[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `branch[serverSideCondition.type] = expression` and `branch[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `branch[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `branch[serverSideCondition.type] = functionBody` and `branch[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `branch[serverSideCondition.type] = functionBody` and `branch[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `branch[serverSideCondition.type] = request=Value` or `branch[serverSideCondition.type] = request!=Value` or `branch[serverSideCondition.type] = requestIsContainedInValue` or `branch[serverSideCondition.type] = requestIsNotContainedInValue` or `branch[serverSideCondition.type] = currentLanguageIsContainedInValue` or `branch[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `branch[serverSideCondition.type] = currentLanguage!=value` or `branch[serverSideCondition.type] = currentLanguage=value` or `branch[serverSideCondition.type] = cgiEnvDadName=value` or `branch[serverSideCondition.type] = cgiEnvDadName!=value` or `branch[serverSideCondition.type] = cgiEnvServerName=value` or `branch[serverSideCondition.type] = cgiEnvServerName!=value` or `branch[serverSideCondition.type] = cgiEnvHttpHost=value` or `branch[serverSideCondition.type] = cgiEnvHttpHost!=value` or `branch[serverSideCondition.type] = item=value` or `branch[serverSideCondition.type] = item!=value` or `branch[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `branch[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `branch[serverSideCondition.type] = textIsContainedInValue` or `branch[serverSideCondition.type] = textIsNotContainedInValue` or `branch[serverSideCondition.type] = text=value` or `branch[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `branch[serverSideCondition.type] = item=value` or `branch[serverSideCondition.type] = item!=value` or `branch[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `branch[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `branch[serverSideCondition.type] = itemIsNull` or `branch[serverSideCondition.type] = itemIsNotNull` or `branch[serverSideCondition.type] = itemIsZero` or `branch[serverSideCondition.type] = itemIsNotZero` or `branch[serverSideCondition.type] = itemIsNullOrZero` or `branch[serverSideCondition.type] = itemIsNotNullAndNotZero` or `branch[serverSideCondition.type] = itemContainsNoSpaces` or `branch[serverSideCondition.type] = itemIsNumeric` or `branch[serverSideCondition.type] = itemIsNotNumeric` or `branch[serverSideCondition.type] = itemIsAlphanumeric` or `branch[serverSideCondition.type] = itemIsInColonDelimitedList` or `branch[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `branch[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `branch[serverSideCondition.type] = userPreference=value` or `branch[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `branch[serverSideCondition.type] = currentPage=page` or `branch[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `branch[serverSideCondition.type] = currentPageInList` or `branch[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `branch[serverSideCondition.type] = textIsContainedInItem` or `branch[serverSideCondition.type] = textIsContainedInValue` or `branch[serverSideCondition.type] = textIsNotContainedInValue` or `branch[serverSideCondition.type] = text=value` or `branch[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `branch[serverSideCondition.type] = itemIsInColonDelimitedList` or `branch[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
