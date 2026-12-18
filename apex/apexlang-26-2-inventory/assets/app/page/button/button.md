# button

- componentType: `button`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `buttonName` — `<STRING>`; Enter the name used to reference the button being clicked. When this page is submitted, the value of REQUEST is set to this button name.; Yes; —; —; maxLength=255; —;
- `label` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `region` — `<@region>`; Select the region in which the button will be displayed.; No; —; —; lovType=COMPONENT; —;
- `slot` — `<STRING>`; —; Yes; —; —; lovType=SLOTS; —;
- `startNewLayout` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `startNewRow` — `<BOOLEAN>`; —; Yes; `true`; —; —; `button[layout.startNewLayout] = false`;
- `rowCssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; —;
- `column` — `<STRING>`; —; No; —; —; lovType=GRID_COLUMNS; —;
- `newColumn` — `<BOOLEAN>`; —; Yes; `true`; —; —; `button[layout.startNewLayout] = false` and `button[layout.startNewRow] = false` or `?`;
- `columnSpan` — `<STRING>`; —; No; —; —; lovType=GRID_COLUMNS; —;
- `rowSpan` — `<NUMBER>`; —; No; —; —; —; —;
- `columnCssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; —;
- `columnAttributes` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; —;
- `horizontalAlignment` — `<STRING>`; —; Yes; `right`; `<enum:[left:"Left", right:"Right"]>`; —; `button[layout.slot] = TOP` or `button[layout.slot] = TOP_AND_BOTTOM` or `button[layout.slot] = ABOVE_BOX` or `button[layout.slot] = BELOW_BOX` or `button[layout.slot] = BOTTOM`;
- `alignment` — `<STRING>`; —; Yes; `leftCenter`; `<enum:[center:"Center", centerBottom:"Center bottom", centerCenter:"Center center", centerTop:"Center top", left:"Left", leftBottom:"Left bottom", leftCenter:"Left center", leftTop:"Left top", right:"Right", rightBottom:"Right bottom", rightCenter:"Right center", rightTop:"Right top"]>`; —; `button[layout.slot] = BODY`;

### appearance

- `buttonTemplate` — `<@buttonTemplate>`; —; Yes; —; `<enum:[@/icon, @/text, @/text-with-icon]>`; —; —;
- `hot` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `showAsDisabled` — `<BOOLEAN>`; Specify whether to render the button or menu entries as disabled instead of hiding them if the defined server-side condition evaluates to FALSE.; Yes; `false`; —; —; ?;
- `templateOptions` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;
- `cssClasses` — `<STRING>`; Enter classes to add to this component. You may add multiple classes by separating them with spaces.; No; —; —; acceptsArray, maxLength=255; —;
- `icon` — `<STRING>`; —; No; —; —; maxLength=255; —;

### behavior

- `type` — `<STRING>`; —; Yes; `standard`; `<enum:[standard:"Standard", menu:"Menu"]>`; —; —;
- `action` — `<STRING>`; —; Yes; `submitPage`; `<enum:[submitPage:"Submit Page", triggerAction:"Trigger Action", redirectThisApp:"Redirect to Page in this Application", redirectOtherApp:"Redirect to Page in a different Application", redirectUrl:"Redirect to URL", definedByDynamicAction:"Defined by Dynamic Action", resetPage:"Reset Page", nextPage:"Next Page", previousPage:"Previous Page"]>`; deprecatedValues=resetPage, nextPage, previousPage; `button[behavior.type] = standard [explicit]`;
- `target` — `<COMPLEX>`; Click the Target to invoke a modal dialog. You can enter the target to be called when this button is clicked. Only enter a target for buttons that should not invoke page processing when clicked (for example, a Cancel button).; Yes; —; —; complexFields={page:STRING [optional, maxLength=80], items:KEY-VALUES<STRING,STRING> [optional], clearCache:STRING [optional, maxLength=80, multiValueDelimiter=,], action:STRING [optional, values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional, maxLength=275], anchor:STRING [optional, maxLength=80], session:STRING [required, default=&SESSION., maxLength=80], debug:STRING [required, default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required, default=false], otherArgs:STRING [optional, maxLength=4000]}; `button[behavior.type] = standard [explicit]` and (`button[behavior.action] = redirectThisApp [explicit]` or `button[behavior.action] = redirectOtherApp [explicit]`);
- `targetUrl` — `<STRING>`; Enter the URL to call when this button is clicked. Only enter a target for buttons that should not invoke page processing when clicked, for example a Cancel button.; Yes; —; —; maxLength=4000; `button[behavior.type] = standard [explicit]` and `button[behavior.action] = redirectUrl [explicit]`;
- `executeValidations` — `<BOOLEAN>`; —; Yes; `true`; —; —; `button[behavior.type] = standard [explicit]` and (`button[behavior.action] = submitPage [explicit]` or `button[behavior.action] = redirectUrl [explicit]` or `button[behavior.action] = definedByDynamicAction [explicit]` or `button[behavior.action] = triggerAction [explicit]`);
- `showProcessing` — `<BOOLEAN>`; —; Yes; `false`; —; —; `button[behavior.type] = standard [explicit]` and `button[behavior.action] = submitPage [explicit]`;
- `warnOnUnsavedChanges` — `<STRING>`; —; No; —; `<enum:[doNotCheck:"Do Not Check"]>`; —; `button[behavior.type] = standard [explicit]` and `button[behavior.action] != definedByDynamicAction` and `button[behavior.action] != triggerAction`;
- `databaseAction` — `<STRING>`; —; No; —; `<enum:[insert:"SQL INSERT action", update:"SQL UPDATE action", delete:"SQL DELETE action"]>`; —; `button[behavior.type] = standard [explicit]`;
- `requiresConfirmation` — `<BOOLEAN>`; —; Yes; `false`; —; —; `button[behavior.type] = standard [explicit]`;

### confirmation

- `message` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html, maxLength=4000; `button[behavior.type] = standard [explicit]` and `button[behavior.requiresConfirmation] = true [explicit]`;
- `style` — `<STRING>`; —; No; —; `<enum:[information:"Information", warning:"Warning", danger:"Danger", success:"Success"]>`; —; `button[behavior.type] = standard [explicit]` and `button[behavior.requiresConfirmation] = true [explicit]`;

### advanced

- `htmlDomId` — `<STRING>`; Enter the DOM ID for the button. If defined, the DOM ID is used as the ID for the button. The DOM ID can be useful when developing custom JavaScript behavior for the button. If the DOM ID is not defined, the button generates an internal ID. Note: The template must include the #DOM_ID# substitution string, in order for the button to utilize the DOM ID entered.; No; —; —; maxLength=255, metadataValidation=`{"regExp":"^[^:/,+?^'\" \t\n\r]+$","error":{"en":"Value can not contain whitespace, comma, single quote, double quote or characters :, /, +,?, ^"}}`; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `customAttributes` — `<STRING>`; Enter HTML text to include for this button:    For buttons of type HTML Button, this text is added to the HTML element definition.   For buttons based on templates, your template must include the #BUTTON_ATTRIBUTES# substitution string.  You can use this attribute to control tab stops; No; —; —; maxLength=2000; —;
- `preText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `postText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `requestSourceType` — `<STRING>`; —; No; —; `<enum:[staticValue:"Static Value", databaseColumn:"Database Column", item:"Item", sqlQuerySingleValue:"SQL Query (return single value)", sqlQueryMultipleValues:"SQL Query (return colon separated value)", plsqlExpression:"PL/SQL Expression", plsqlFunctionBody:"PL/SQL Function Body", preference:"Preference", null:"Null"]>`; deprecatedValues=staticValue, databaseColumn, item, sqlQuerySingleValue, sqlQueryMultipleValues, plsqlExpression, plsqlFunctionBody, preference, null; —;
- `requestSource` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `button[advanced.requestSourceType] is present`;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `button[serverSideCondition.type] = rowsReturned` or `button[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `button[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `button[serverSideCondition.type] = expression` and `button[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `button[serverSideCondition.type] = expression` and `button[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `button[serverSideCondition.type] = expression` and `button[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `button[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `button[serverSideCondition.type] = functionBody` and `button[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `button[serverSideCondition.type] = functionBody` and `button[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `button[serverSideCondition.type] = request=Value` or `button[serverSideCondition.type] = request!=Value` or `button[serverSideCondition.type] = requestIsContainedInValue` or `button[serverSideCondition.type] = requestIsNotContainedInValue` or `button[serverSideCondition.type] = currentLanguageIsContainedInValue` or `button[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `button[serverSideCondition.type] = currentLanguage!=value` or `button[serverSideCondition.type] = currentLanguage=value` or `button[serverSideCondition.type] = cgiEnvDadName=value` or `button[serverSideCondition.type] = cgiEnvDadName!=value` or `button[serverSideCondition.type] = cgiEnvServerName=value` or `button[serverSideCondition.type] = cgiEnvServerName!=value` or `button[serverSideCondition.type] = cgiEnvHttpHost=value` or `button[serverSideCondition.type] = cgiEnvHttpHost!=value` or `button[serverSideCondition.type] = item=value` or `button[serverSideCondition.type] = item!=value` or `button[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `button[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `button[serverSideCondition.type] = textIsContainedInValue` or `button[serverSideCondition.type] = textIsNotContainedInValue` or `button[serverSideCondition.type] = text=value` or `button[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `button[serverSideCondition.type] = item=value` or `button[serverSideCondition.type] = item!=value` or `button[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `button[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `button[serverSideCondition.type] = itemIsNull` or `button[serverSideCondition.type] = itemIsNotNull` or `button[serverSideCondition.type] = itemIsZero` or `button[serverSideCondition.type] = itemIsNotZero` or `button[serverSideCondition.type] = itemIsNullOrZero` or `button[serverSideCondition.type] = itemIsNotNullAndNotZero` or `button[serverSideCondition.type] = itemContainsNoSpaces` or `button[serverSideCondition.type] = itemIsNumeric` or `button[serverSideCondition.type] = itemIsNotNumeric` or `button[serverSideCondition.type] = itemIsAlphanumeric` or `button[serverSideCondition.type] = itemIsInColonDelimitedList` or `button[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `button[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `button[serverSideCondition.type] = userPreference=value` or `button[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `button[serverSideCondition.type] = currentPage=page` or `button[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `button[serverSideCondition.type] = currentPageInList` or `button[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `button[serverSideCondition.type] = textIsContainedInItem` or `button[serverSideCondition.type] = textIsContainedInValue` or `button[serverSideCondition.type] = textIsNotContainedInValue` or `button[serverSideCondition.type] = text=value` or `button[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `button[serverSideCondition.type] = itemIsInColonDelimitedList` or `button[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
