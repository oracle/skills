# facetGroup

- componentType: `facetGroup`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = facetedSearch`

## Properties

### label (direct group)

- `label` — `<STRING>`; ~Enter the label of the facet group.~; Yes; —; —; maxLength=4000; —;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `maxHeight` — `<INTEGER>`; —; No; —; —; —; —;

### appearance

- `icon` — `<STRING>`; Enter the classes for the icon you want to use to identify this facet. You may add multiple classes by separating them with spaces.             If your theme uses Font APEX then review the Universal Theme Sample Application to view available icons and modifiers. (help links: https://oracleapex.com/ut) [original linked help: {"en":"<p>Enter the classes for the icon you want to use to identify this facet. You may add multiple classes by separating them with spaces.</p>\\n            <p>If your theme uses Font APEX then review the <a rel=\\"noopener noreferrer external\\" target=\\"_blank\\" href=\\"https://oracleapex.com/ut\\">Universal Theme Sample Application</a> to view available icons and modifiers.</p>"}]; No; —; —; maxLength=255; —;
- `display` — `<STRING>`; —; Yes; `inline`; `<enum:[inline:"Inline", addFilterDialog:"Add Filter Dialog"]>`; —; —;

### listEntries

- `computeCounts` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `showCounts` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facetGroup[listEntries.computeCounts] = true [explicit]`;
- `zeroCountEntries` — `<STRING>`; —; Yes; `hide`; `<enum:[hide:"Hide", disable:"Disable", showLast:"Show Last"]>`; —; `facetGroup[listEntries.computeCounts] = true [explicit]`;
- `sortByTopCounts` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facetGroup[listEntries.computeCounts] = true [explicit]` and `facetGroup[listEntries.showCounts] = true [explicit]`;
- `showSelectedFirst` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `maxDisplayedEntries` — `<INTEGER>`; —; No; —; —; —; —;

### actionsMenu

- `chart` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facetGroup[listEntries.computeCounts] = true [explicit]` and `facetGroup[appearance.display] = inline [explicit]`;

### advanced

- `showChartInitially` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facetGroup[listEntries.computeCounts] = true [explicit]` and `facetGroup[appearance.display] = inline [explicit]` and `facetGroup[actionsMenu.chart] = true [explicit]`;
- `collapsible` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facetGroup[appearance.display] = inline [explicit]`;
- `initiallyCollapsed` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facetGroup[appearance.display] = inline [explicit]` and `facetGroup[advanced.collapsible] = true [explicit]`;
- `cssClasses` — `<STRING>`; Enter classes to add to this facet group. You may add multiple classes by separating them with spaces.; No; —; —; acceptsArray, maxLength=255; `facetGroup[appearance.display] = inline [explicit]`;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `combineFilters` — `<STRING>`; —; Yes; `or`; `<enum:[or:"OR (Union)", and:"AND (Intersect)"]>`; —; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `facetGroup[serverSideCondition.type] = rowsReturned` or `facetGroup[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `facetGroup[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `facetGroup[serverSideCondition.type] = expression` and `facetGroup[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `facetGroup[serverSideCondition.type] = expression` and `facetGroup[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `facetGroup[serverSideCondition.type] = expression` and `facetGroup[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `facetGroup[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `facetGroup[serverSideCondition.type] = functionBody` and `facetGroup[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `facetGroup[serverSideCondition.type] = functionBody` and `facetGroup[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `facetGroup[serverSideCondition.type] = request=Value` or `facetGroup[serverSideCondition.type] = request!=Value` or `facetGroup[serverSideCondition.type] = requestIsContainedInValue` or `facetGroup[serverSideCondition.type] = requestIsNotContainedInValue` or `facetGroup[serverSideCondition.type] = currentLanguageIsContainedInValue` or `facetGroup[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `facetGroup[serverSideCondition.type] = currentLanguage!=value` or `facetGroup[serverSideCondition.type] = currentLanguage=value` or `facetGroup[serverSideCondition.type] = cgiEnvDadName=value` or `facetGroup[serverSideCondition.type] = cgiEnvDadName!=value` or `facetGroup[serverSideCondition.type] = cgiEnvServerName=value` or `facetGroup[serverSideCondition.type] = cgiEnvServerName!=value` or `facetGroup[serverSideCondition.type] = cgiEnvHttpHost=value` or `facetGroup[serverSideCondition.type] = cgiEnvHttpHost!=value` or `facetGroup[serverSideCondition.type] = item=value` or `facetGroup[serverSideCondition.type] = item!=value` or `facetGroup[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `facetGroup[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `facetGroup[serverSideCondition.type] = textIsContainedInValue` or `facetGroup[serverSideCondition.type] = textIsNotContainedInValue` or `facetGroup[serverSideCondition.type] = text=value` or `facetGroup[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `facetGroup[serverSideCondition.type] = item=value` or `facetGroup[serverSideCondition.type] = item!=value` or `facetGroup[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `facetGroup[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `facetGroup[serverSideCondition.type] = itemIsNull` or `facetGroup[serverSideCondition.type] = itemIsNotNull` or `facetGroup[serverSideCondition.type] = itemIsZero` or `facetGroup[serverSideCondition.type] = itemIsNotZero` or `facetGroup[serverSideCondition.type] = itemIsNullOrZero` or `facetGroup[serverSideCondition.type] = itemIsNotNullAndNotZero` or `facetGroup[serverSideCondition.type] = itemContainsNoSpaces` or `facetGroup[serverSideCondition.type] = itemIsNumeric` or `facetGroup[serverSideCondition.type] = itemIsNotNumeric` or `facetGroup[serverSideCondition.type] = itemIsAlphanumeric` or `facetGroup[serverSideCondition.type] = itemIsInColonDelimitedList` or `facetGroup[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `facetGroup[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `facetGroup[serverSideCondition.type] = userPreference=value` or `facetGroup[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `facetGroup[serverSideCondition.type] = currentPage=page` or `facetGroup[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `facetGroup[serverSideCondition.type] = currentPageInList` or `facetGroup[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `facetGroup[serverSideCondition.type] = textIsContainedInItem` or `facetGroup[serverSideCondition.type] = textIsContainedInValue` or `facetGroup[serverSideCondition.type] = textIsNotContainedInValue` or `facetGroup[serverSideCondition.type] = text=value` or `facetGroup[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `facetGroup[serverSideCondition.type] = itemIsInColonDelimitedList` or `facetGroup[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
