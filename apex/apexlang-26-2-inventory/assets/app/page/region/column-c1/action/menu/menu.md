# menu

- componentType: `menu`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = interactiveReport`

## Properties

### identification (direct group)

- `type` — `<STRING>`; —; Yes; `menuEntry`; `<enum:[menuEntry:"Menu Entry", subMenu:"Sub-Menu", separator:"Separator"]>`; —; —;
- `label` — `<STRING>`; Enter the text to be displayed in the menu.; Yes; —; —; maxLength=255; `menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`;
- `parentMenu` — `<@menu>`; —; No; —; —; lovType=COMPONENT; —;

### layout

- `sequence` — `<NUMBER>`; Enter the display sequence for this menu entry. This is used to evaluate the display condition and render in the order defined.; Yes; —; —; —; —;

### behavior

- `type` — `<STRING>`; —; Yes; `redirectThisApp`; `<enum:[redirectThisApp:"Redirect to Page in this Application", redirectOtherApp:"Redirect to Page in a different Application", redirectUrl:"Redirect to URL", triggerAction:"Trigger Action"]>`; —; `menu[identification.type] = menuEntry [explicit]`;
- `target` — `<COMPLEX>`; —; Yes; —; —; complexFields={page:STRING [optional, maxLength=80], items:KEY-VALUES<STRING,STRING> [optional], clearCache:STRING [optional, maxLength=80, multiValueDelimiter=,], action:STRING [optional, values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional, maxLength=275], anchor:STRING [optional, maxLength=80], session:STRING [required, default=&SESSION., maxLength=80], debug:STRING [required, default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required, default=false], otherArgs:STRING [optional, maxLength=4000]}; `menu[identification.type] = menuEntry [explicit]` and (`menu[behavior.type] = redirectThisApp [explicit]` or `menu[behavior.type] = redirectOtherApp [explicit]`);
- `targetUrl` — `<STRING>`; —; Yes; —; —; maxLength=4000; `menu[identification.type] = menuEntry [explicit]` and `menu[behavior.type] = redirectUrl [explicit]`;
- `linkAttributes` — `<STRING>`; —; No; —; —; maxLength=4000; `menu[identification.type] = menuEntry [explicit]` and (`menu[behavior.type] = redirectThisApp [explicit]` or `menu[behavior.type] = redirectOtherApp [explicit]` or `menu[behavior.type] = redirectUrl [explicit]`);

### appearance

- `icon` — `<STRING>`; —; No; —; —; maxLength=255; `menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; `menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`) and (`menu[serverSideCondition.type] = rowsReturned` or `menu[serverSideCondition.type] = noRowsReturned`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `menu[serverSideCondition.type] = expression` and (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`);
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `menu[serverSideCondition.type] = expression` and `menu[serverSideCondition.language] = sql [explicit]` and (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`);
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `menu[serverSideCondition.type] = expression` and `menu[serverSideCondition.language] = plsql [explicit]` and (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`);
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `menu[serverSideCondition.type] = expression` and `menu[serverSideCondition.language] = javaScript-mle [explicit]` and (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `menu[serverSideCondition.type] = functionBody` and (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `menu[serverSideCondition.type] = functionBody` and `menu[serverSideCondition.language] = plsql [explicit]` and (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `menu[serverSideCondition.type] = functionBody` and `menu[serverSideCondition.language] = javaScript-mle [explicit]` and (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`);
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`) and (`menu[serverSideCondition.type] = request=Value` or `menu[serverSideCondition.type] = request!=Value` or `menu[serverSideCondition.type] = requestIsContainedInValue` or `menu[serverSideCondition.type] = requestIsNotContainedInValue` or `menu[serverSideCondition.type] = currentLanguageIsContainedInValue` or `menu[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `menu[serverSideCondition.type] = currentLanguage!=value` or `menu[serverSideCondition.type] = currentLanguage=value` or `menu[serverSideCondition.type] = cgiEnvDadName=value` or `menu[serverSideCondition.type] = cgiEnvDadName!=value` or `menu[serverSideCondition.type] = cgiEnvServerName=value` or `menu[serverSideCondition.type] = cgiEnvServerName!=value` or `menu[serverSideCondition.type] = cgiEnvHttpHost=value` or `menu[serverSideCondition.type] = cgiEnvHttpHost!=value` or `menu[serverSideCondition.type] = item=value` or `menu[serverSideCondition.type] = item!=value` or `menu[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `menu[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `menu[serverSideCondition.type] = textIsContainedInValue` or `menu[serverSideCondition.type] = textIsNotContainedInValue` or `menu[serverSideCondition.type] = text=value` or `menu[serverSideCondition.type] = text!=value`);
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`) and (`menu[serverSideCondition.type] = item=value` or `menu[serverSideCondition.type] = item!=value` or `menu[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `menu[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `menu[serverSideCondition.type] = itemIsNull` or `menu[serverSideCondition.type] = itemIsNotNull` or `menu[serverSideCondition.type] = itemIsZero` or `menu[serverSideCondition.type] = itemIsNotZero` or `menu[serverSideCondition.type] = itemIsNullOrZero` or `menu[serverSideCondition.type] = itemIsNotNullAndNotZero` or `menu[serverSideCondition.type] = itemContainsNoSpaces` or `menu[serverSideCondition.type] = itemIsNumeric` or `menu[serverSideCondition.type] = itemIsNotNumeric` or `menu[serverSideCondition.type] = itemIsAlphanumeric` or `menu[serverSideCondition.type] = itemIsInColonDelimitedList` or `menu[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `menu[serverSideCondition.type] = textIsContainedInItem`);
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`) and (`menu[serverSideCondition.type] = userPreference=value` or `menu[serverSideCondition.type] = userPreference!=value`);
- `page` — `<INTEGER>`; —; Yes; —; —; —; (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`) and (`menu[serverSideCondition.type] = currentPage=page` or `menu[serverSideCondition.type] = currentPage!=page`);
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`) and (`menu[serverSideCondition.type] = currentPageInList` or `menu[serverSideCondition.type] = currentPageNotInList`);
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`) and (`menu[serverSideCondition.type] = textIsContainedInItem` or `menu[serverSideCondition.type] = textIsContainedInValue` or `menu[serverSideCondition.type] = textIsNotContainedInValue` or `menu[serverSideCondition.type] = text=value` or `menu[serverSideCondition.type] = text!=value`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`) and (`menu[serverSideCondition.type] = itemIsInColonDelimitedList` or `menu[serverSideCondition.type] = itemIsNotInColonDelimitedList`);
- `executeCondition` — `<STRING>`; —; Yes; `forEachRow`; `<enum:[forEachRow:"For Each Row", once:"Once"]>`; —; `menu[serverSideCondition.type] is present` and `menu[serverSideCondition.type] != never` and (`menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`);

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `menu[identification.type] = menuEntry [explicit]` or `menu[identification.type] = subMenu [explicit]`;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
