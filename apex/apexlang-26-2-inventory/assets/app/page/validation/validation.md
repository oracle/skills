# validation

- componentType: `validation`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name for the validation. This name should be descriptive so that developers can easily identify conditions being checked.; Yes; —; —; maxLength=255; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### validation

- `editableRegion` — `<@region>`; —; No; —; —; lovType=COMPONENT; —;
- `type` — `<STRING>`; —; Yes; `expression`; `<enum:[rowsReturned, noRowsReturned, expression, plsqlError, functionBodyReturningBoolean, functionBody, itemIsNotNull, itemIsNotNullOrZero, itemIsNotZero, itemContainsNoSpaces, itemIsAlphanumeric, itemIsNumeric, itemIsAValidDate, itemIsAValidTimestamp, item=Value, item!=Value, itemIsContainedInValue, itemIsNotContainedInValue, itemContainsOnlyCharsInValue, itemContainsAtLeastOneOfCharsInValue, itemContainsNoneOfCharsInValue, itemMatchesRegexp]>`; —; `validation[validation.editableRegion] is absent`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; (`validation[validation.type] = rowsReturned [explicit]` or `validation[validation.type] = noRowsReturned [explicit]`) and (`validation[validation.editableRegion] is absent` or `validation[validation.editableRegion] is present`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `validation[validation.type] = expression [explicit]` and (`validation[validation.editableRegion] is absent` or `validation[validation.editableRegion] is present`);
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `validation[validation.type] = expression [explicit]` and `validation[validation.language] = sql [explicit]` and (`validation[validation.editableRegion] is absent` or `validation[validation.editableRegion] is present`);
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `validation[validation.type] = expression [explicit]` and `validation[validation.language] = plsql [explicit]` and (`validation[validation.editableRegion] is absent` or `validation[validation.editableRegion] is present`);
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `validation[validation.type] = expression [explicit]` and `validation[validation.language] = javaScript-mle [explicit]` and (`validation[validation.editableRegion] is absent` or `validation[validation.editableRegion] is present`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; (`validation[validation.type] = functionBodyReturningBoolean [explicit]` or `validation[validation.type] = functionBody [explicit]`) and (`validation[validation.editableRegion] is absent` or `validation[validation.editableRegion] is present`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `validation[validation.language] = plsql [explicit]` and (`validation[validation.type] = functionBodyReturningBoolean [explicit]` or `validation[validation.type] = functionBody [explicit]`) and (`validation[validation.editableRegion] is absent` or `validation[validation.editableRegion] is present`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `validation[validation.language] = javaScript-mle [explicit]` and (`validation[validation.type] = functionBodyReturningBoolean [explicit]` or `validation[validation.type] = functionBody [explicit]`) and (`validation[validation.editableRegion] is absent` or `validation[validation.editableRegion] is present`);
- `plsqlCodeRaisingError` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `validation[validation.type] = plsqlError [explicit]` and (`validation[validation.editableRegion] is absent` or `validation[validation.editableRegion] is present`);
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `validation[validation.editableRegion] is absent` and `?`;
- `regexp` — `<STRING>`; —; Yes; —; —; maxLength=4000; `validation[validation.type] = itemMatchesRegexp [explicit]` and `validation[validation.editableRegion] is absent` or `validation[validation.type] = columnMatchesRegexp [explicit]` and `validation[validation.editableRegion] is present`;
- `value` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; (`validation[validation.type] = item=Value [explicit]` or `validation[validation.type] = item!=Value [explicit]` or `validation[validation.type] = itemIsContainedInValue [explicit]` or `validation[validation.type] = itemIsNotContainedInValue [explicit]` or `validation[validation.type] = itemContainsAtLeastOneOfCharsInValue [explicit]` or `validation[validation.type] = itemContainsOnlyCharsInValue [explicit]` or `validation[validation.type] = itemContainsNoneOfCharsInValue [explicit]`) and `validation[validation.editableRegion] is absent` or (`validation[validation.type] = column=Value [explicit]` or `validation[validation.type] = column!=Value [explicit]` or `validation[validation.type] = columnIsContainedInValue [explicit]` or `validation[validation.type] = columnIsNotContainedInValue [explicit]` or `validation[validation.type] = columnContainsAtLeastOneOfCharsInValue [explicit]` or `validation[validation.type] = columnContainsOnlyCharsInValue [explicit]` or `validation[validation.type] = columnContainsNoneOfCharsInValue [explicit]`) and `validation[validation.editableRegion] is present`;
- `type` — `<STRING>`; —; Yes; `expression`; `<enum:[rowsReturned, noRowsReturned, expression, plsqlError, functionBodyReturningBoolean, functionBody, columnIsNotNull, columnIsNotNullOrZero, columnIsNotZero, columnContainsNoSpaces, columnIsAlphanumeric, columnIsNumeric, columnIsAValidDate, columnIsAValidTimestamp, column=Value, column!=Value, columnIsContainedInValue, columnIsNotContainedInValue, columnContainsOnlyCharsInValue, columnContainsAtLeastOneOfCharsInValue, columnContainsNoneOfCharsInValue, columnMatchesRegexp]>`; —; `validation[validation.editableRegion] is present`;
- `column` — `<STRING>`; —; Yes; —; —; maxLength=128; `validation[validation.editableRegion] is present` and `?`;
- `alwaysExecute` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### error

- `errorMessage` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `validation[validation.editableRegion] is absent` and `validation[validation.type] != functionBody` and `validation[validation.editableRegion] is present` or `?`;
- `displayLocation` — `<STRING>`; —; Yes; `inlineWithFieldAndInNotification`; `<enum:[inlineWithFieldAndInNotification:"Inline with Field and in Notification", inlineWithField:"Inline with Field", inlineInNotification:"Inline in Notification", onErrorPage:"On Error Page"]>`; —; —;
- `associatedItem` — `<@pageItem>`; —; No; —; —; lovType=COMPONENT; `validation[validation.editableRegion] is absent`;
- `associatedColumn` — `<STRING>`; —; No; —; —; maxLength=255; `validation[validation.editableRegion] is present`;

### serverSideCondition

- `whenButtonPressed` — `<@button>`; —; No; —; —; lovType=COMPONENT; —;
- `executionScope` — `<STRING>`; —; Yes; `forCreatedAndModifiedRows`; `<enum:[forCreatedAndModifiedRows:"For Created and Modified Rows", allSubmittedRows:"All Submitted Rows"]>`; —; `validation[validation.editableRegion] is present`;
- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `validation[serverSideCondition.type] = rowsReturned` or `validation[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `validation[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `validation[serverSideCondition.type] = expression` and `validation[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `validation[serverSideCondition.type] = expression` and `validation[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `validation[serverSideCondition.type] = expression` and `validation[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `validation[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `validation[serverSideCondition.type] = functionBody` and `validation[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `validation[serverSideCondition.type] = functionBody` and `validation[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `validation[serverSideCondition.type] = request=Value` or `validation[serverSideCondition.type] = request!=Value` or `validation[serverSideCondition.type] = requestIsContainedInValue` or `validation[serverSideCondition.type] = requestIsNotContainedInValue` or `validation[serverSideCondition.type] = currentLanguageIsContainedInValue` or `validation[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `validation[serverSideCondition.type] = currentLanguage!=value` or `validation[serverSideCondition.type] = currentLanguage=value` or `validation[serverSideCondition.type] = cgiEnvDadName=value` or `validation[serverSideCondition.type] = cgiEnvDadName!=value` or `validation[serverSideCondition.type] = cgiEnvServerName=value` or `validation[serverSideCondition.type] = cgiEnvServerName!=value` or `validation[serverSideCondition.type] = cgiEnvHttpHost=value` or `validation[serverSideCondition.type] = cgiEnvHttpHost!=value` or `validation[serverSideCondition.type] = item=value` or `validation[serverSideCondition.type] = item!=value` or `validation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `validation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `validation[serverSideCondition.type] = textIsContainedInValue` or `validation[serverSideCondition.type] = textIsNotContainedInValue` or `validation[serverSideCondition.type] = text=value` or `validation[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `validation[serverSideCondition.type] = item=value` or `validation[serverSideCondition.type] = item!=value` or `validation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `validation[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `validation[serverSideCondition.type] = itemIsNull` or `validation[serverSideCondition.type] = itemIsNotNull` or `validation[serverSideCondition.type] = itemIsZero` or `validation[serverSideCondition.type] = itemIsNotZero` or `validation[serverSideCondition.type] = itemIsNullOrZero` or `validation[serverSideCondition.type] = itemIsNotNullAndNotZero` or `validation[serverSideCondition.type] = itemContainsNoSpaces` or `validation[serverSideCondition.type] = itemIsNumeric` or `validation[serverSideCondition.type] = itemIsNotNumeric` or `validation[serverSideCondition.type] = itemIsAlphanumeric` or `validation[serverSideCondition.type] = itemIsInColonDelimitedList` or `validation[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `validation[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `validation[serverSideCondition.type] = userPreference=value` or `validation[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `validation[serverSideCondition.type] = currentPage=page` or `validation[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `validation[serverSideCondition.type] = currentPageInList` or `validation[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `validation[serverSideCondition.type] = textIsContainedInItem` or `validation[serverSideCondition.type] = textIsContainedInValue` or `validation[serverSideCondition.type] = textIsNotContainedInValue` or `validation[serverSideCondition.type] = text=value` or `validation[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `validation[serverSideCondition.type] = itemIsInColonDelimitedList` or `validation[serverSideCondition.type] = itemIsNotInColonDelimitedList`;
- `executeCondition` — `<STRING>`; —; Yes; `forEachRow`; `<enum:[forEachRow:"For Each Row", once:"Once"]>`; —; `validation[validation.editableRegion] is present` and `validation[serverSideCondition.type] is present` and `validation[serverSideCondition.type] != never`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
