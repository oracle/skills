# entry

- componentType: `entry`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `list[source.type] = staticValues`

## Properties

### label (direct group)

- `label` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### icon

- `imageIconCssClasses` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `attributes` — `<STRING>`; —; No; —; —; maxLength=2000; —;
- `altAttribute` — `<STRING>`; —; No; —; —; maxLength=4000; —;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `parentEntry` — `<@entry>`; —; No; —; —; lovType=COMPONENT; —;
- `subentriesList` — `<@list>`; —; No; —; —; lovType=COMPONENT; —;

### isCurrent

- `type` — `<STRING>`; —; Yes; `targetPage`; `<enum:[targetPage:"Target Page", pages:"Pages", existsSqlQuery:"Exists SQL Query", notExistsSqlQuery:"Not Exists SQL Query", expression:"Expression", always:"Always", never:"Never"]>`; —; —;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `entry[isCurrent.type] = pages [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `entry[isCurrent.type] = existsSqlQuery [explicit]` or `entry[isCurrent.type] = notExistsSqlQuery [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `entry[isCurrent.type] = expression [explicit]`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `entry[isCurrent.type] = expression [explicit]` and `entry[isCurrent.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `entry[isCurrent.type] = expression [explicit]` and `entry[isCurrent.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `entry[isCurrent.type] = expression [explicit]` and `entry[isCurrent.language] = javaScript-mle [explicit]`;

### link

- `target` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=275], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; —;
- `linkAttributes` — `<STRING>`; —; No; —; —; maxLength=4000; `entry[link.target] is present`;

### clickCounting

- `countClicks` — `<BOOLEAN>`; —; Yes; `false`; —; —; `entry[link.target] is present`;
- `category` — `<STRING>`; —; No; —; —; maxLength=255; `entry[link.target] is present` and `entry[clickCounting.countClicks] = true [explicit]`;

### userDefinedAttributes

- `translatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `1` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `2` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `3` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `4` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `5` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `6` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `7` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `8` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `9` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `10` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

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

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
