# column

- componentType: `column`
- identifierRequired: true
- identifierProperty: `columnName`
- appliesWhen: (`region[identification.type] in [columnToggleReport, reflowReport]` or `region[identification.type] satisfies: Has "Region Columns"`)

## Properties

### identification (direct group)

- `columnName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=128; —;
- `show` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### source

- `dataType` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### heading

- `heading` — `<STRING>`; —; No; —; —; maxLength=4000; (`region[identification.type] in [columnToggleReport, reflowReport]` or `region[identification.type] satisfies: Has "Heading" Column Attribute`) and `column[identification.show] = true [explicit]`;
- `alignment` — `<STRING>`; —; Yes; `start`; `<enum:[start:"start", center:"center", end:"end"]>`; —; (`region[identification.type] in [columnToggleReport, reflowReport]` or `region[identification.type] satisfies: Has "Heading Alignment" Column Attribute`) and `column[identification.show] = true [explicit]`;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `columnAlignment` — `<STRING>`; —; Yes; `start`; `<enum:[start:"start", center:"center", end:"end"]>`; —; (`region[identification.type] in [columnToggleReport, reflowReport]` or `region[identification.type] satisfies: Has "Alignment" Column Attribute`) and `column[identification.show] = true [explicit]`;

### appearance

- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; `column[source.dataType] = DATE` or `column[source.dataType] = TIMESTAMP` or `column[source.dataType] = TIMESTAMP_TZ` or `column[source.dataType] = TIMESTAMP_LTZ` or `column[source.dataType] = NUMBER`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; (`region[identification.type] in [columnToggleReport, reflowReport]` or `region[identification.type] satisfies: Has "CSS Class" Column Attribute`) and `column[identification.show] = true [explicit]`;

### advanced

- `customAttributes` — `<STRING>`; —; No; —; —; maxLength=2000; (`region[identification.type] in [columnToggleReport, reflowReport]` or `region[identification.type] satisfies: Has "Custom Attributes" Column Attribute`) and `column[identification.show] = true [explicit]`;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; `column[identification.show] = true [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `column[identification.show] = true [explicit]` and (`column[serverSideCondition.type] = rowsReturned` or `column[serverSideCondition.type] = noRowsReturned`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `column[identification.show] = true [explicit]` and `column[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `column[identification.show] = true [explicit]` and `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `column[identification.show] = true [explicit]` and `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `column[identification.show] = true [explicit]` and `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `column[identification.show] = true [explicit]` and `column[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `column[identification.show] = true [explicit]` and `column[serverSideCondition.type] = functionBody` and `column[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `column[identification.show] = true [explicit]` and `column[serverSideCondition.type] = functionBody` and `column[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[identification.show] = true [explicit]` and (`column[serverSideCondition.type] = request=Value` or `column[serverSideCondition.type] = request!=Value` or `column[serverSideCondition.type] = requestIsContainedInValue` or `column[serverSideCondition.type] = requestIsNotContainedInValue` or `column[serverSideCondition.type] = currentLanguageIsContainedInValue` or `column[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `column[serverSideCondition.type] = currentLanguage!=value` or `column[serverSideCondition.type] = currentLanguage=value` or `column[serverSideCondition.type] = cgiEnvDadName=value` or `column[serverSideCondition.type] = cgiEnvDadName!=value` or `column[serverSideCondition.type] = cgiEnvServerName=value` or `column[serverSideCondition.type] = cgiEnvServerName!=value` or `column[serverSideCondition.type] = cgiEnvHttpHost=value` or `column[serverSideCondition.type] = cgiEnvHttpHost!=value` or `column[serverSideCondition.type] = item=value` or `column[serverSideCondition.type] = item!=value` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `column[serverSideCondition.type] = textIsContainedInValue` or `column[serverSideCondition.type] = textIsNotContainedInValue` or `column[serverSideCondition.type] = text=value` or `column[serverSideCondition.type] = text!=value`);
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `column[identification.show] = true [explicit]` and (`column[serverSideCondition.type] = item=value` or `column[serverSideCondition.type] = item!=value` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `column[serverSideCondition.type] = itemIsNull` or `column[serverSideCondition.type] = itemIsNotNull` or `column[serverSideCondition.type] = itemIsZero` or `column[serverSideCondition.type] = itemIsNotZero` or `column[serverSideCondition.type] = itemIsNullOrZero` or `column[serverSideCondition.type] = itemIsNotNullAndNotZero` or `column[serverSideCondition.type] = itemContainsNoSpaces` or `column[serverSideCondition.type] = itemIsNumeric` or `column[serverSideCondition.type] = itemIsNotNumeric` or `column[serverSideCondition.type] = itemIsAlphanumeric` or `column[serverSideCondition.type] = itemIsInColonDelimitedList` or `column[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `column[serverSideCondition.type] = textIsContainedInItem`);
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `column[identification.show] = true [explicit]` and (`column[serverSideCondition.type] = userPreference=value` or `column[serverSideCondition.type] = userPreference!=value`);
- `page` — `<INTEGER>`; —; Yes; —; —; —; `column[identification.show] = true [explicit]` and (`column[serverSideCondition.type] = currentPage=page` or `column[serverSideCondition.type] = currentPage!=page`);
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `column[identification.show] = true [explicit]` and (`column[serverSideCondition.type] = currentPageInList` or `column[serverSideCondition.type] = currentPageNotInList`);
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[identification.show] = true [explicit]` and (`column[serverSideCondition.type] = textIsContainedInItem` or `column[serverSideCondition.type] = textIsContainedInValue` or `column[serverSideCondition.type] = textIsNotContainedInValue` or `column[serverSideCondition.type] = text=value` or `column[serverSideCondition.type] = text!=value`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `column[identification.show] = true [explicit]` and (`column[serverSideCondition.type] = itemIsInColonDelimitedList` or `column[serverSideCondition.type] = itemIsNotInColonDelimitedList`);

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `column[identification.show] = true [explicit]`;
- `escapeSpecialChars` — `<BOOLEAN>`; —; Yes; `true`; —; —; (`region[identification.type] in [columnToggleReport, reflowReport]` or `region[identification.type] satisfies: Has "Escape Special Characters" Column Attribute`);

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
