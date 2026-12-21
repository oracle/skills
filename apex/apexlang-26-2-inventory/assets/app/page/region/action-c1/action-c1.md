# action

- componentType: `action`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = cards`

## Properties

### identification (direct group)

- `type` — `<STRING>`; —; Yes; `button`; `<enum:[button:"Button", fullCard:"Full Card", title:"Title", subtitle:"Subtitle", media:"Media"]>`; —; —;
- `label` — `<STRING>`; Enter the text to be displayed on the button. If button display type is icon, this text becomes the ALT text for the icon image.; Yes; —; —; maxLength=255; `action[identification.type] = button [explicit]`;

### layout

- `position` — `<STRING>`; —; Yes; `primary`; `<enum:[primary:"Primary", secondary:"Secondary"]>`; —; `action[identification.type] = button [explicit]`;
- `sequence` — `<NUMBER>`; Enter the display sequence for this action. This is used to evaluate the display condition and render in the order defined.; Yes; —; —; —; —;

### behavior

- `type` — `<STRING>`; —; Yes; `redirectThisApp`; `<enum:[redirectThisApp:"Redirect to Page in this Application", redirectOtherApp:"Redirect to Page in a different Application", redirectUrl:"Redirect to URL", triggerAction:"Trigger Action"]>`; —; —;
- `target` — `<COMPLEX>`; —; Yes; —; —; complexFields={page:STRING [optional, maxLength=80], items:KEY-VALUES<STRING,STRING> [optional], clearCache:STRING [optional, maxLength=80, multiValueDelimiter=,], action:STRING [optional, values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional, maxLength=275], anchor:STRING [optional, maxLength=80], session:STRING [required, default=&SESSION., maxLength=80], debug:STRING [required, default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required, default=false], otherArgs:STRING [optional, maxLength=4000]}; `action[behavior.type] = redirectThisApp [explicit]` or `action[behavior.type] = redirectOtherApp [explicit]`;
- `targetUrl` — `<STRING>`; —; Yes; —; —; maxLength=4000; `action[behavior.type] = redirectUrl [explicit]`;
- `linkAttributes` — `<STRING>`; —; No; —; —; maxLength=4000; `action[behavior.type] = redirectThisApp [explicit]` or `action[behavior.type] = redirectOtherApp [explicit]` or `action[behavior.type] = redirectUrl [explicit]`;

### appearance

- `displayType` — `<STRING>`; —; Yes; `text`; `<enum:[text:"Text", icon:"Icon", textWithIcon:"Text with Icon"]>`; —; `action[identification.type] = button [explicit]`;
- `icon` — `<STRING>`; —; Yes; —; —; maxLength=255; `action[identification.type] = button [explicit]` and (`action[appearance.displayType] = icon [explicit]` or `action[appearance.displayType] = textWithIcon [explicit]`);
- `hot` — `<BOOLEAN>`; Specify whether to use the Normal or Hot button when rendering this button.; Yes; `false`; —; —; `action[identification.type] = button [explicit]`;
- `cssClasses` — `<STRING>`; Enter classes to add to this component. You may add multiple classes by separating them with spaces.; No; —; —; acceptsArray, maxLength=255; `action[identification.type] = button [explicit]`;

### advanced

- `staticId` — `<STRING>`; —; Yes; `action`; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `action[serverSideCondition.type] = rowsReturned` or `action[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `action[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `action[serverSideCondition.type] = expression` and `action[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `action[serverSideCondition.type] = expression` and `action[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `action[serverSideCondition.type] = expression` and `action[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `action[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `action[serverSideCondition.type] = functionBody` and `action[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `action[serverSideCondition.type] = functionBody` and `action[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `action[serverSideCondition.type] = request=Value` or `action[serverSideCondition.type] = request!=Value` or `action[serverSideCondition.type] = requestIsContainedInValue` or `action[serverSideCondition.type] = requestIsNotContainedInValue` or `action[serverSideCondition.type] = currentLanguageIsContainedInValue` or `action[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `action[serverSideCondition.type] = currentLanguage!=value` or `action[serverSideCondition.type] = currentLanguage=value` or `action[serverSideCondition.type] = cgiEnvDadName=value` or `action[serverSideCondition.type] = cgiEnvDadName!=value` or `action[serverSideCondition.type] = cgiEnvServerName=value` or `action[serverSideCondition.type] = cgiEnvServerName!=value` or `action[serverSideCondition.type] = cgiEnvHttpHost=value` or `action[serverSideCondition.type] = cgiEnvHttpHost!=value` or `action[serverSideCondition.type] = item=value` or `action[serverSideCondition.type] = item!=value` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `action[serverSideCondition.type] = textIsContainedInValue` or `action[serverSideCondition.type] = textIsNotContainedInValue` or `action[serverSideCondition.type] = text=value` or `action[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `action[serverSideCondition.type] = item=value` or `action[serverSideCondition.type] = item!=value` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `action[serverSideCondition.type] = itemIsNull` or `action[serverSideCondition.type] = itemIsNotNull` or `action[serverSideCondition.type] = itemIsZero` or `action[serverSideCondition.type] = itemIsNotZero` or `action[serverSideCondition.type] = itemIsNullOrZero` or `action[serverSideCondition.type] = itemIsNotNullAndNotZero` or `action[serverSideCondition.type] = itemContainsNoSpaces` or `action[serverSideCondition.type] = itemIsNumeric` or `action[serverSideCondition.type] = itemIsNotNumeric` or `action[serverSideCondition.type] = itemIsAlphanumeric` or `action[serverSideCondition.type] = itemIsInColonDelimitedList` or `action[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `action[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `action[serverSideCondition.type] = userPreference=value` or `action[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `action[serverSideCondition.type] = currentPage=page` or `action[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `action[serverSideCondition.type] = currentPageInList` or `action[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `action[serverSideCondition.type] = textIsContainedInItem` or `action[serverSideCondition.type] = textIsContainedInValue` or `action[serverSideCondition.type] = textIsNotContainedInValue` or `action[serverSideCondition.type] = text=value` or `action[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `action[serverSideCondition.type] = itemIsInColonDelimitedList` or `action[serverSideCondition.type] = itemIsNotInColonDelimitedList`;
- `executeCondition` — `<STRING>`; —; Yes; `forEachRow`; `<enum:[forEachRow:"For Each Row", once:"Once"]>`; —; `action[serverSideCondition.type] is present` and `action[serverSideCondition.type] != never`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
