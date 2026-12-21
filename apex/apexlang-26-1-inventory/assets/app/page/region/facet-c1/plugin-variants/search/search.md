# plugin-variants/search

- componentType: `facet`
- identifierRequired: true
- identifierProperty: `name`
- appliesWhen: `region[identification.type] = facetedSearch`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; `P#PAGE_ID#_NEW`; —; declarationIdentifier, maxLength=255, textCase=UPPER; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[search:"Search"]>`; —; —;

### settings

- `searchType` — `<STRING>`; —; Yes; `rowSearch`; `<enum:[rowSearch:"Row Search", oracleText:"Oracle Text"]>`; maxLength=4000; —;
- `inputField` — `<STRING>`; —; Yes; `topOfFacetedSearchRegion`; `<enum:[topOfFacetedSearchRegion:"Top of Faceted Search Region", externalPageItem:"External Page Item"]>`; maxLength=4000; —;
- `externalPageItem` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `facet[settings.inputField] = externalPageItem [explicit]`;

### label

- `label` — `<STRING>`; Enter the label for the facet.     The label displays on the page only if the facet displays. The label for type Search is visually hidden, but available to assistive technology.; No; —; —; maxLength=4000; `facet[identification.type] = search`;
- `showLabelForCurrentFacet` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facet[identification.type] = search` and `facet[identification.type] != NATIVE_SEARCH`;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `maxHeight` — `<INTEGER>`; —; No; —; —; —; `?`;

### appearance

- `valuePlaceholder` — `<STRING>`; —; No; —; —; maxLength=255; `facet[identification.type] = search`;
- `icon` — `<STRING>`; Enter the classes for the icon you want to use to identify this facet. You may add multiple classes by separating them with spaces.             If your theme uses Font APEX then review the Universal Theme Sample Application to view available icons and modifiers. (help links: https://oracleapex.com/ut) [original linked help: {"en":"<p>Enter the classes for the icon you want to use to identify this facet. You may add multiple classes by separating them with spaces.</p>\\n            <p>If your theme uses Font APEX then review the <a rel=\\"noopener noreferrer external\\" target=\\"_blank\\" href=\\"https://oracleapex.com/ut\\">Universal Theme Sample Application</a> to view available icons and modifiers.</p>"}]; No; —; —; maxLength=255; `facet[identification.type] != NATIVE_SEARCH`;
- `display` — `<STRING>`; —; Yes; `inline`; `<enum:[inline:"Inline", addFilterDialog:"Add Filter Dialog"]>`; —; `facet[identification.type] != NATIVE_SEARCH`;

### advanced

- `collapsible` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facet[identification.type] != NATIVE_SEARCH` and `facet[appearance.display] = inline [explicit]`;
- `initiallyCollapsed` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facet[identification.type] != NATIVE_SEARCH` and `facet[appearance.display] = inline [explicit]` and `facet[advanced.collapsible] = true [explicit]`;
- `cssClasses` — `<STRING>`; Enter classes to add to this facet. You may add multiple classes by separating them with spaces.; No; —; —; acceptsArray, maxLength=255; `facet[identification.type] != NATIVE_SEARCH` and `facet[appearance.display] = inline [explicit]`;

### source

- `databaseColumn` — `<STRING>`; Enter the case sensitive database column name used as the source for this facet.; Yes; —; —; maxLength=128; `facet[identification.type] != NATIVE_SEARCH`;
- `dbColumns` — `<STRING>`; —; No; —; —; maxLength=4000; `facet[identification.type] = NATIVE_SEARCH`;
- `dataType` — `<STRING>`; —; Yes; `varchar2`; `<enum:[varchar2:"VARCHAR2", number:"NUMBER", date:"DATE", timestamp:"TIMESTAMP", timestampWithTimeZone:"TIMESTAMP WITH TIME ZONE", timestampWithLocalTimeZone:"TIMESTAMP WITH LOCAL TIME ZONE", intervalYearToMonth:"INTERVAL YEAR TO MONTH", intervalDayToSecond:"INTERVAL DAY TO SECOND", clob:"CLOB", blob:"BLOB", boolean:"BOOLEAN", rowid:"ROWID", bfile:"BFILE", sdoGeometry:"SDO_GEOMETRY"]>`; maxLength=128; `facet[identification.type] != NATIVE_SEARCH`;

### dependingOn

- `facet` — `<@facet>`; —; No; —; —; lovType=COMPONENT; `facet[identification.type] != NATIVE_SEARCH`;
- `type` — `<STRING>`; —; Yes; `isNotNull`; `<enum:[=:"equal to", !=:"not equal to", inList:"in list", notInList:"not in list", isNull:"is null", isNotNull:"is not null"]>`; —; `facet[identification.type] != NATIVE_SEARCH` and `facet[dependingOn.facet] is present`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `facet[identification.type] != NATIVE_SEARCH` and `facet[dependingOn.facet] is present` and (`facet[dependingOn.type] = = [explicit]` or `facet[dependingOn.type] = != [explicit]`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `facet[identification.type] != NATIVE_SEARCH` and `facet[dependingOn.facet] is present` and (`facet[dependingOn.type] = inList [explicit]` or `facet[dependingOn.type] = notInList [explicit]`);

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `facet[serverSideCondition.type] = rowsReturned` or `facet[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `facet[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `facet[serverSideCondition.type] = expression` and `facet[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `facet[serverSideCondition.type] = expression` and `facet[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `facet[serverSideCondition.type] = expression` and `facet[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `facet[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `facet[serverSideCondition.type] = functionBody` and `facet[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `facet[serverSideCondition.type] = functionBody` and `facet[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `facet[serverSideCondition.type] = request=Value` or `facet[serverSideCondition.type] = request!=Value` or `facet[serverSideCondition.type] = requestIsContainedInValue` or `facet[serverSideCondition.type] = requestIsNotContainedInValue` or `facet[serverSideCondition.type] = currentLanguageIsContainedInValue` or `facet[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `facet[serverSideCondition.type] = currentLanguage!=value` or `facet[serverSideCondition.type] = currentLanguage=value` or `facet[serverSideCondition.type] = cgiEnvDadName=value` or `facet[serverSideCondition.type] = cgiEnvDadName!=value` or `facet[serverSideCondition.type] = cgiEnvServerName=value` or `facet[serverSideCondition.type] = cgiEnvServerName!=value` or `facet[serverSideCondition.type] = cgiEnvHttpHost=value` or `facet[serverSideCondition.type] = cgiEnvHttpHost!=value` or `facet[serverSideCondition.type] = item=value` or `facet[serverSideCondition.type] = item!=value` or `facet[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `facet[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `facet[serverSideCondition.type] = textIsContainedInValue` or `facet[serverSideCondition.type] = textIsNotContainedInValue` or `facet[serverSideCondition.type] = text=value` or `facet[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `facet[serverSideCondition.type] = item=value` or `facet[serverSideCondition.type] = item!=value` or `facet[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `facet[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `facet[serverSideCondition.type] = itemIsNull` or `facet[serverSideCondition.type] = itemIsNotNull` or `facet[serverSideCondition.type] = itemIsZero` or `facet[serverSideCondition.type] = itemIsNotZero` or `facet[serverSideCondition.type] = itemIsNullOrZero` or `facet[serverSideCondition.type] = itemIsNotNullAndNotZero` or `facet[serverSideCondition.type] = itemContainsNoSpaces` or `facet[serverSideCondition.type] = itemIsNumeric` or `facet[serverSideCondition.type] = itemIsNotNumeric` or `facet[serverSideCondition.type] = itemIsAlphanumeric` or `facet[serverSideCondition.type] = itemIsInColonDelimitedList` or `facet[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `facet[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `facet[serverSideCondition.type] = userPreference=value` or `facet[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `facet[serverSideCondition.type] = currentPage=page` or `facet[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `facet[serverSideCondition.type] = currentPageInList` or `facet[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `facet[serverSideCondition.type] = textIsContainedInItem` or `facet[serverSideCondition.type] = textIsContainedInValue` or `facet[serverSideCondition.type] = textIsNotContainedInValue` or `facet[serverSideCondition.type] = text=value` or `facet[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `facet[serverSideCondition.type] = itemIsInColonDelimitedList` or `facet[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;
- `encryptSessionState` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facet[identification.type] = search`;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### lov

- `type` — `<STRING>`; —; Conditional; —; `<enum:[sharedComponent:"Shared Component", sqlQuery:"SQL Query", staticValues:"Static Values", functionBody:"Function Body returning SQL Query", distinctValues:"Distinct Values"]>`; requiredWhen=facet[identification.type] requires feature LOV; `facet[identification.type] satisfies: Has List of Values`;
- `lov` — `<@lov>`; —; Yes; —; —; lovType=COMPONENT; `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] = sharedComponent`;
- `sqlQuery` — `<STRING>`; Enter the SQL query definition to populate this list of values. Generally list of value queries are of the form:  select [displayValue],        [returnValue]   from ...  where ...  order by ...  Each column selected must have a unique name or alias. Oracle recommends using an alias on any column that includes an SQL expression. Note: When defining a Popup LOV item type, if you would like to display multiple columns in the popup, you must instead define your List of Values in Shared Components, with the required additional metadata. Inline list of values can only be used to display single columns for Popup LOVs.; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] = sqlQuery`;
- `staticValues` — `<STRING>`; —; Yes; `STATIC:Display1\;Return1,Display2\;Return2`; —; multiline, fenceLanguage=none, maxLength=4000; `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] = staticValues`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] = functionBody` and `facet[lov.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] = functionBody` and `facet[lov.language] = javaScript-mle [explicit]`;
- `sortDirection` — `<STRING>`; —; Yes; `asc`; `<enum:[asc:"Ascending", desc:"Descending"]>`; —; `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] = distinctValues`;
- `includeNullOption` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facet[identification.type] satisfies: Facet: LOV Display Null Value` and `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] is present`;
- `nullDisplayValue` — `<STRING>`; Enter the text to be displayed within the list NULL option at the top of this list.; Yes; —; —; maxLength=255; `facet[identification.type] satisfies: Facet: LOV Display Null Value` and `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] is present` and `facet[lov.includeNullOption] = true [explicit]`;

### cascadingLov

- `parentFacet` — `<STRING>`; —; No; —; —; textCase=UPPER; `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] = sharedComponent`;
- `lovColumn` — `<STRING>`; —; Yes; —; —; maxLength=128; `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] = sharedComponent` and `facet[cascadingLov.parentFacet] is present`;
- `parentRequired` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] = sharedComponent` and `facet[cascadingLov.parentFacet] is present`;

### appearance

- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; `facet[identification.type] satisfies: Format Mask Date Only` and `facet[identification.type] != NATIVE_SEARCH` and (`facet[source.dataType] = date [explicit]` or `facet[source.dataType] = timestamp [explicit]` or `facet[source.dataType] = timestampWithTimeZone [explicit]` or `facet[source.dataType] = timestampWithLocalTimeZone [explicit]`);

### listEntries

- `computeCounts` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facet[identification.type] satisfies: Facet: Gather Occurrences`;
- `showCounts` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facet[identification.type] satisfies: Facet: Gather Occurrences` and `facet[listEntries.computeCounts] = true [explicit]`;
- `zeroCountEntries` — `<STRING>`; —; Yes; `hide`; `<enum:[hide:"Hide", disable:"Disable", showLast:"Show Last"]>`; —; `facet[identification.type] satisfies: Facet: Gather Occurrences` and `facet[listEntries.computeCounts] = true [explicit]`;
- `sortByTopCounts` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facet[identification.type] satisfies: Facet: Gather Occurrences` and `facet[listEntries.computeCounts] = true [explicit]` and `facet[listEntries.showCounts] = true [explicit]` and (`facet[identification.type] = NATIVE_CHECKBOX` or `facet[identification.type] = NATIVE_RADIOGROUP`);
- `showSelectedFirst` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facet[identification.type] satisfies: Facet: Show Selected First` and `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] is present`;
- `maxDisplayedEntries` — `<INTEGER>`; —; No; —; —; —; `facet[identification.type] satisfies: Facet: Maximum Displayed Entries` and `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] is present`;
- `allowToExclude` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facet[identification.type] = NATIVE_CHECKBOX` or `facet[identification.type] = NATIVE_RADIOGROUP` or `facet[identification.type] = NATIVE_RANGE`;
- `displayFilterInitially` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facet[identification.type] satisfies: Facet: Client-Side Filtering` and `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] is present`;

### actionsMenu

- `filter` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facet[identification.type] satisfies: Facet: Client-Side Filtering` and `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] is present` and `facet[identification.type] != NATIVE_SEARCH` and `facet[appearance.display] = inline [explicit]`;
- `chart` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facet[identification.type] satisfies: Facet: Gather Occurrences` and `facet[listEntries.computeCounts] = true [explicit]` and `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] is present`;

### advanced

- `showChartInitially` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facet[identification.type] satisfies: Facet: Gather Occurrences` and `facet[listEntries.computeCounts] = true [explicit]` and `facet[identification.type] satisfies: Has List of Values` and `facet[lov.type] is present` and `facet[actionsMenu.chart] = true [explicit]` and `facet[identification.type] != NATIVE_SEARCH` and `facet[appearance.display] = inline [explicit]`;

### multipleValues

- `type` — `<STRING>`; —; No; —; `<enum:[delimitedList:"Delimited List", jsonArray:"JSON Array"]>`; —; `facet[identification.type] = NATIVE_CHECKBOX` or `facet[identification.type] = NATIVE_RADIOGROUP` or `facet[identification.type] = NATIVE_SELECT_LIST`;
- `separator` — `<STRING>`; —; Yes; `:`; —; maxLength=5, metadataValidation=`{"regExp":"^(?:[^\\\\\"]|\\\\[nt]|\\\\(?!005[Cc]|0022)[0-9ABCDEFabcdef]{4})$","error":{"en":"Only one character, Tab (\\n) , Linefeed (\\t) or a Unicode encoding value of the form \\xxxx is allowed. The characters \\,\" or their Unicode-encoded representation are not allowed."}}`; `facet[multipleValues.type] = delimitedList` and (`facet[identification.type] = NATIVE_CHECKBOX` or `facet[identification.type] = NATIVE_RADIOGROUP` or `facet[identification.type] = NATIVE_SELECT_LIST`);
- `trimWhitespace` — `<BOOLEAN>`; —; Yes; `false`; —; —; `facet[multipleValues.type] = delimitedList` and (`facet[identification.type] = NATIVE_CHECKBOX` or `facet[identification.type] = NATIVE_RADIOGROUP` or `facet[identification.type] = NATIVE_SELECT_LIST`);
- `filterCombination` — `<STRING>`; —; Yes; `or`; `<enum:[or:"OR (Union)", and:"AND (Intersect)"]>`; —; `facet[multipleValues.type] is present` and (`facet[identification.type] = NATIVE_CHECKBOX` or `facet[identification.type] = NATIVE_RADIOGROUP` or `facet[identification.type] = NATIVE_SELECT_LIST`);

### default

- `type` — `<STRING>`; —; No; —; `<enum:[static:"Static", item:"Item", sqlQuerySingleValue:"SQL Query (return single value)", sqlQueryMultipleValues:"SQL Query (return multiple values)", expression:"Expression", functionBody:"Function Body", sequence:"Sequence"]>`; —; `facet[identification.type] satisfies: Has Source Attributes`;
- `staticValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = static`;
- `item` — `<STRING>`; —; Yes; —; —; textCase=UPPER; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = item`;
- `sqlQuerySingleValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = sqlQuerySingleValue`;
- `sqlQueryMultipleValues` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = sqlQueryMultipleValues`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = expression` and `facet[default.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = expression` and `facet[default.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = expression` and `facet[default.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = functionBody` and `facet[default.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = functionBody` and `facet[default.language] = javaScript-mle [explicit]`;
- `sequence` — `<STRING>`; —; Yes; —; —; maxLength=128; `facet[identification.type] satisfies: Has Source Attributes` and `facet[default.type] = sequence`;

### security

- `escapeSpecialChars` — `<BOOLEAN>`; —; Yes; `true`; —; —; `facet[identification.type] satisfies: Has Escape Special Characters Attribute`;
