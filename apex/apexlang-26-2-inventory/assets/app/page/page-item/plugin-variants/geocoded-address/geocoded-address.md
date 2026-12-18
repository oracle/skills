# plugin-variants/geocodedAddress

- componentType: `pageItem`
- identifierRequired: true
- identifierProperty: `name`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; `P#PAGE_ID#_NEW`; —; declarationIdentifier, maxLength=255, textCase=UPPER; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[geocodedAddress:"Geocoded Address"]>`; —; —;

### geocodingInput

- `countryType` — `<STRING>`; Choose whether to use a static country for geocoding, or whether to derive the country from an item.; Yes; `static`; `<enum:[static:"Static", item:"Item"]>`; maxLength=4000; —;
- `country` — `<STRING>`; Pick a page or application item to get the country for geocoding from. The item must contain the 2-digit ISO code for a country.; Yes; —; —; maxLength=4000, textCase=UPPER; `pageItem[geocodingInput.countryType] = item [explicit]`;
- `country` — `<STRING>`; Pick the country to use for geocoding.; Yes; `us`; `<enum:[us:"United States", uk:"United Kingdom", de:"Germany", fr:"France", it:"Italy ", ca:"Canada", nl:"Netherlands", be:"Belgium", at:"Austria", ch:"Switzerland", es:"Spain", pt:"Portugal", ru:"Russian Federation", ee:"Estonia", in:"India", mx:"Mexico", au:"Australia", br:"Brazil", cl:"Chile", cz:"Czech Republic", no:"Norway", fi:"Finland", dk:"Denmark", hk:"Hong Kong", ie:"Ireland", lv:"Latvia", ro:"Romania", co:"Colombia", pl:"Poland", ae:"United Arab Emirates", hu:"Hungary", sa:"Saudi Arabia", za:"South Africa"]>`; maxLength=4000; `pageItem[geocodingInput.countryType] = static [explicit]`;
- `addressItem` — `<STRING>`; Pick the item containing unstructured address parts, separated by comma.; Yes; —; —; maxLength=4000, textCase=UPPER; `pageItem[settings.structuredAddress] = false [explicit]`;
- `streetItem` — `<STRING>`; Pick the item containing the Street part of the address.; Yes; —; —; maxLength=4000, textCase=UPPER; `pageItem[settings.structuredAddress] = true [explicit]`;
- `houseNoItem` — `<STRING>`; Pick the item containing the House Number part of the address.; No; —; —; maxLength=4000, textCase=UPPER; `pageItem[settings.structuredAddress] = true [explicit]`;
- `postalCodeItem` — `<STRING>`; Pick the item containing the Postal Code part of the address.; No; —; —; maxLength=4000, textCase=UPPER; `pageItem[settings.structuredAddress] = true [explicit]`;
- `cityItem` — `<STRING>`; Pick the item containing the City part of the address.; No; —; —; maxLength=4000, textCase=UPPER; `pageItem[settings.structuredAddress] = true [explicit]`;
- `citySubAreaItem` — `<STRING>`; Pick the item containing the Sub Area (within a City) part of the address.; No; —; —; maxLength=4000, textCase=UPPER; `pageItem[settings.structuredAddress] = true [explicit]`;
- `regionItem` — `<STRING>`; Pick the item containing the Region (State) part of the address.; No; —; —; maxLength=4000, textCase=UPPER; `pageItem[settings.structuredAddress] = true [explicit]`;

### label

- `label` — `<STRING>`; —; No; —; —; maxLength=4000; `pageItem[identification.type] = geocodedAddress`;
- `alignment` — `<STRING>`; —; Yes; `rightCenter`; `<enum:[above:"Above ", below:"Below", center:"Center", centerBottom:"Center bottom", centerCenter:"Center center", centerTop:"Center top", left:"Left", leftBottom:"Left bottom", leftCenter:"Left center", leftTop:"Left top", right:"Right", rightBottom:"Right bottom", rightCenter:"Right center", rightTop:"Right top"]>`; —; `pageItem[identification.type] = geocodedAddress`;
- `tableCellAttributes` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `pageItem[identification.type] = geocodedAddress` and `pageItem[label.alignment] != above [explicit]`;

### settings

- `structuredAddress` — `<BOOLEAN>`; Whether address parts are provided to the geocoding service in a structured or unstructured manner. Structured means that explicit page items are mapped to address parts like Street, Postal Code, City or Region. This leads to more accurate geocoding results, and also allows to feed the  corrected addresses back to the page items. Unstructured means that only one item is used for the whole address\; parts are separated by comma. This mode does not allow to feed corrected addresses back to the page item.; Yes; `true`; —; —; —;
- `sanitizeAddress` — `<BOOLEAN>`; Enable this switch to feed address data from the geocoding service back to the mapped items.; Yes; `true`; —; —; `pageItem[settings.structuredAddress] = true [explicit]`;
- `triggerGeocoding` — `<STRING>`; Determine when to trigger geocoding. This includes the browser performing the REST request to the geocoding service and showing the popup window with possible matches.; Yes; `automatic`; `<enum:[automatic:"Automatic", dynamicAction:"Dynamic Action", jquerySelector:"jQuery Selector"]>`; maxLength=4000; —;
- `selector` — `<STRING>`; Provide the jQuery selector referencing the element which triggers geocoding. Buttons will trigger geocoding on click, other elements will trigger on change.; No; —; —; maxLength=4000; `pageItem[settings.triggerGeocoding] = jquerySelector [explicit]`;

### geocodingResult

- `matchVectorItem` — `<STRING>`; Pick a page item for the Geocoder to return the Match Vector into. The match vector is a 17-digit string with detailed information about how each address attribute has been matched against the data used for geocoding. Match Vector digits can have the following values:  0: The input attribute is not null and is matched with a non-null value. 1: The input attribute is null and is matched with a null value. 2: The input attribute is not null and is replaced by a different non-null value. 3: The input attribute is not null and is replaced by a null value. 4: The input attribute is null and is replaced by a non-null value.   Match Vector digits and the address attribute corresponding to each:  3: Address Point (exact address matched in data used for geocoding) 4: Point Of Interest Name 5: House Number 6: Street Prefix 7: Street Name 8: Street Suffix 9: Street Type 10: Secondary Unit 11: City 14: Region 15: Country 16: Postal Code 17: Postal Add-On Code other digits are unused yet. ; No; —; —; maxLength=4000, textCase=UPPER; —;

### lov

- `displayExtraValues` — `<BOOLEAN>`; —; Yes; `true`; —; —; `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] is present` and `?`;

### genAI

- `agent` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; `pageItem[identification.type] satisfies: Configurable "AI Enabled"` and `pageItem[genAI.enabled] = true` or `?`;
- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; `pageItem[identification.type] satisfies: Configurable "AI Enabled"` and `pageItem[genAI.enabled] = true` and `pageItem[genAI.agent] is absent` or `?`;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `pageItem[identification.type] satisfies: Configurable "AI System Prompt"` and `pageItem[identification.type] satisfies: Configurable "AI Enabled"` and `pageItem[genAI.enabled] = true` and `pageItem[genAI.agent] is absent` or `?`;
- `welcomeMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `pageItem[identification.type] satisfies: Requires AI Chat Widget` and `pageItem[identification.type] satisfies: Configurable "AI Enabled"` and `pageItem[genAI.enabled] = true` and `pageItem[genAI.agent] is absent` or `?`;

### multipleValues

- `type` — `<STRING>`; —; Conditional; —; `<enum:[delimitedList:"Delimited List", jsonArray:"JSON Array"]>`; metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"hasToExist":true,"type":"EQUALS","value":"Y","pluginAttributeStaticId":"multi_selection","pluginName":"NATIVE_COMBOBOX"}]}; `pageItem[identification.type] satisfies: Optional Multiple Values` and (`?` or `pageItem[settings.additionalOutputs] is absent` or `pageItem[settings.pageActionOnSelection] = none [explicit]`);
- `separator` — `<STRING>`; —; Yes; `:`; —; maxLength=5, metadataValidation=`{"regExp":"^(?!\\\\$)(?!\\\"$)(?:(?!\\\\005[Cc]|\\\\0022|\").)*$","error":{"en":"Not allowed are \\\", also not in the \\xxxx format."}}`; `pageItem[multipleValues.type] = delimitedList [explicit]` and `pageItem[identification.type] satisfies: Always Multiple Values` or `pageItem[multipleValues.type] = delimitedList` and `pageItem[identification.type] satisfies: Optional Multiple Values` and (`?` or `pageItem[settings.additionalOutputs] is absent` or `pageItem[settings.pageActionOnSelection] = none [explicit]`);

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `region` — `<@region>`; Select the region in which the item will be displayed.; No; —; —; lovType=COMPONENT; —;
- `slot` — `<STRING>`; —; Yes; —; —; lovType=SLOTS; —;
- `startNewLayout` — `<BOOLEAN>`; —; Yes; `false`; —; —; `pageItem[identification.type] = geocodedAddress`;
- `startNewRow` — `<BOOLEAN>`; —; Yes; `true`; —; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[layout.startNewLayout] = false` or `?`;
- `rowCssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `pageItem[identification.type] = geocodedAddress`;
- `column` — `<STRING>`; —; No; —; —; lovType=GRID_COLUMNS; `pageItem[identification.type] = geocodedAddress`;
- `newColumn` — `<BOOLEAN>`; —; Yes; `true`; —; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[layout.startNewLayout] = false` and `pageItem[layout.startNewRow] = false` or `?`;
- `columnSpan` — `<STRING>`; —; No; —; —; lovType=GRID_COLUMNS; `pageItem[identification.type] = geocodedAddress`;
- `rowSpan` — `<NUMBER>`; —; No; —; —; —; `pageItem[identification.type] = geocodedAddress`;
- `labelColumnSpan` — `<STRING>`; —; No; —; —; lovType=GRID_COLUMNS; `pageItem[identification.type] = geocodedAddress`;
- `columnCssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `pageItem[identification.type] = geocodedAddress`;
- `columnAttributes` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `pageItem[identification.type] = geocodedAddress`;

### appearance

- `template` — `<@fieldTemplate>`; —; No; —; `<enum:[@/hidden, @/optional, @/optional-above, @/optional-floating, @/required, @/required-above, @/required-floating]>`; —; `pageItem[identification.type] = geocodedAddress`;
- `templateOptions` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; `pageItem[identification.type] = geocodedAddress` and `pageItem[appearance.template] is present`;
- `cssClasses` — `<STRING>`; Enter classes to add to this item. You may add multiple classes by separating them with spaces.         This property can be used to make style modifications to the item, beyond template options, or to provide a simpler way of selecting this item via JavaScript.         Note: To apply CSS classes to the HTML form element tag, please see the CSS Classes property under the Advanced group.; No; —; —; acceptsArray, maxLength=255; `pageItem[identification.type] = geocodedAddress` and `pageItem[appearance.template] is present`;
- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] = geocodedAddress`;

### validation

- `valueRequired` — `<BOOLEAN>`; —; Yes; `false`; —; —; `pageItem[identification.type] = geocodedAddress` and `?`;

### advanced

- `warnOnUnsavedChanges` — `<STRING>`; —; No; —; `<enum:[ignore:"Ignore"]>`; —; —;

### source

- `formRegion` — `<@region>`; —; No; —; —; lovType=COMPONENT; `pageItem[identification.type] = geocodedAddress`;
- `column` — `<STRING>`; —; Yes; —; —; maxLength=128; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is present`;
- `dataType` — `<STRING>`; —; Yes; —; `<enum:[varchar2:"VARCHAR2", number:"NUMBER", date:"DATE", timestamp:"TIMESTAMP", timestampWithTimeZone:"TIMESTAMP WITH TIME ZONE", timestampWithLocalTimeZone:"TIMESTAMP WITH LOCAL TIME ZONE", intervalYearToMonth:"INTERVAL YEAR TO MONTH", intervalDayToSecond:"INTERVAL DAY TO SECOND", clob:"CLOB", blob:"BLOB", boolean:"BOOLEAN", rowid:"ROWID", bfile:"BFILE", sdoGeometry:"SDO_GEOMETRY"]>`; maxLength=128; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is present`;
- `queryOnly` — `<BOOLEAN>`; —; Yes; `false`; —; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is present` and `pageItem[source.dataType] != rowid`;
- `primaryKey` — `<BOOLEAN>`; —; Yes; `false`; —; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is present`;
- `type` — `<STRING>`; —; Yes; `null`; `<enum:[staticValue:"Static Value", databaseColumn:"Database Column", item:"Item", sqlQuerySingleValue:"SQL Query (return single value)", sqlQueryMultipleValues:"SQL Query (return multiple values)", expression:"Expression", functionBody:"Function Body", preference:"Preference", null:"Null"]>`; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent`;
- `staticValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = staticValue [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and (`pageItem[source.type] = sqlQuerySingleValue [explicit]` or `pageItem[source.type] = sqlQueryMultipleValues [explicit]`);
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = item [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = expression [explicit]`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = expression [explicit]` and `pageItem[source.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = expression [explicit]` and `pageItem[source.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = expression [explicit]` and `pageItem[source.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = functionBody [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = functionBody [explicit]` and `pageItem[source.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = functionBody [explicit]` and `pageItem[source.language] = javaScript-mle [explicit]`;
- `databaseColumn` — `<STRING>`; —; Yes; —; —; maxLength=128; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = databaseColumn [explicit]`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=255; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent` and `pageItem[source.type] = preference [explicit]`;
- `used` — `<STRING>`; —; Yes; `onlyWhenSessionStateIsNull`; `<enum:[always:"Always, replacing any existing value in session state", onlyWhenSessionStateIsNull:"Only when current value in session state is null"]>`; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent`;
- `postCalculationComputation` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent`;

### default

- `type` — `<STRING>`; —; No; —; `<enum:[static:"Static", item:"Item", sqlQuerySingleValue:"SQL Query (return single value)", sqlQueryMultipleValues:"SQL Query (return multiple values)", expression:"Expression", functionBody:"Function Body", sequence:"Sequence"]>`; —; `pageItem[identification.type] = geocodedAddress`;
- `staticValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = static`;
- `item` — `<STRING>`; —; Yes; —; —; textCase=UPPER; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = item`;
- `sqlQuerySingleValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = sqlQuerySingleValue`;
- `sqlQueryMultipleValues` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = sqlQueryMultipleValues`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = expression` and `pageItem[default.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = expression` and `pageItem[default.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = expression` and `pageItem[default.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = functionBody` and `pageItem[default.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = functionBody` and `pageItem[default.language] = javaScript-mle [explicit]`;
- `sequence` — `<STRING>`; —; Yes; —; —; maxLength=128; `pageItem[identification.type] = geocodedAddress` and `pageItem[default.type] = sequence`;

### sessionState

- `dataType` — `<STRING>`; —; Yes; `varchar2`; `<enum:[varchar2:"VARCHAR2", clob:"CLOB", boolean:"BOOLEAN"]>`; maxLength=128, internalValues=number:"NUMBER"; —;
- `storage` — `<STRING>`; —; Yes; `session`; `<enum:[request:"Per Request (Memory Only)", session:"Per Session (Persistent)", user:"Per User (Persistent)"]>`; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is absent`;
- `storage` — `<STRING>`; —; Yes; `request`; `<enum:[request:"Per Request (Memory Only)", session:"Per Session (Persistent)"]>`; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[source.formRegion] is present`;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[serverSideCondition.type] = rowsReturned` or `pageItem[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `pageItem[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[serverSideCondition.type] = expression` and `pageItem[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `pageItem[serverSideCondition.type] = expression` and `pageItem[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `pageItem[serverSideCondition.type] = expression` and `pageItem[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `pageItem[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `pageItem[serverSideCondition.type] = functionBody` and `pageItem[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `pageItem[serverSideCondition.type] = functionBody` and `pageItem[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `pageItem[serverSideCondition.type] = request=Value` or `pageItem[serverSideCondition.type] = request!=Value` or `pageItem[serverSideCondition.type] = requestIsContainedInValue` or `pageItem[serverSideCondition.type] = requestIsNotContainedInValue` or `pageItem[serverSideCondition.type] = currentLanguageIsContainedInValue` or `pageItem[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `pageItem[serverSideCondition.type] = currentLanguage!=value` or `pageItem[serverSideCondition.type] = currentLanguage=value` or `pageItem[serverSideCondition.type] = cgiEnvDadName=value` or `pageItem[serverSideCondition.type] = cgiEnvDadName!=value` or `pageItem[serverSideCondition.type] = cgiEnvServerName=value` or `pageItem[serverSideCondition.type] = cgiEnvServerName!=value` or `pageItem[serverSideCondition.type] = cgiEnvHttpHost=value` or `pageItem[serverSideCondition.type] = cgiEnvHttpHost!=value` or `pageItem[serverSideCondition.type] = item=value` or `pageItem[serverSideCondition.type] = item!=value` or `pageItem[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `pageItem[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `pageItem[serverSideCondition.type] = textIsContainedInValue` or `pageItem[serverSideCondition.type] = textIsNotContainedInValue` or `pageItem[serverSideCondition.type] = text=value` or `pageItem[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `pageItem[serverSideCondition.type] = item=value` or `pageItem[serverSideCondition.type] = item!=value` or `pageItem[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `pageItem[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `pageItem[serverSideCondition.type] = itemIsNull` or `pageItem[serverSideCondition.type] = itemIsNotNull` or `pageItem[serverSideCondition.type] = itemIsZero` or `pageItem[serverSideCondition.type] = itemIsNotZero` or `pageItem[serverSideCondition.type] = itemIsNullOrZero` or `pageItem[serverSideCondition.type] = itemIsNotNullAndNotZero` or `pageItem[serverSideCondition.type] = itemContainsNoSpaces` or `pageItem[serverSideCondition.type] = itemIsNumeric` or `pageItem[serverSideCondition.type] = itemIsNotNumeric` or `pageItem[serverSideCondition.type] = itemIsAlphanumeric` or `pageItem[serverSideCondition.type] = itemIsInColonDelimitedList` or `pageItem[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `pageItem[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `pageItem[serverSideCondition.type] = userPreference=value` or `pageItem[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `pageItem[serverSideCondition.type] = currentPage=page` or `pageItem[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `pageItem[serverSideCondition.type] = currentPageInList` or `pageItem[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `pageItem[serverSideCondition.type] = textIsContainedInItem` or `pageItem[serverSideCondition.type] = textIsContainedInValue` or `pageItem[serverSideCondition.type] = textIsNotContainedInValue` or `pageItem[serverSideCondition.type] = text=value` or `pageItem[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `pageItem[serverSideCondition.type] = itemIsInColonDelimitedList` or `pageItem[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### readOnly

- `type` — `<STRING>`; Select a condition type that must be met in order for this component to render as read-only. Not selecting a condition causes the item to render normally. A read-only item is rendered with the same settings as a Display Only item. Note: Set the condition type to Never to always render the item as an enterable field. This setting overwrites any read-only condition setting on the region or page level.; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; `pageItem[identification.type] = geocodedAddress`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and (`pageItem[readOnly.type] = rowsReturned` or `pageItem[readOnly.type] = noRowsReturned`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[readOnly.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[readOnly.type] = expression` and `pageItem[readOnly.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[readOnly.type] = expression` and `pageItem[readOnly.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[readOnly.type] = expression` and `pageItem[readOnly.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `pageItem[identification.type] = geocodedAddress` and `pageItem[readOnly.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[readOnly.type] = functionBody` and `pageItem[readOnly.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[readOnly.type] = functionBody` and `pageItem[readOnly.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `pageItem[identification.type] = geocodedAddress` and (`pageItem[readOnly.type] = request=Value` or `pageItem[readOnly.type] = request!=Value` or `pageItem[readOnly.type] = requestIsContainedInValue` or `pageItem[readOnly.type] = requestIsNotContainedInValue` or `pageItem[readOnly.type] = currentLanguageIsContainedInValue` or `pageItem[readOnly.type] = currentLanguageIsNotContainedInValue` or `pageItem[readOnly.type] = currentLanguage!=value` or `pageItem[readOnly.type] = currentLanguage=value` or `pageItem[readOnly.type] = cgiEnvDadName=value` or `pageItem[readOnly.type] = cgiEnvDadName!=value` or `pageItem[readOnly.type] = cgiEnvServerName=value` or `pageItem[readOnly.type] = cgiEnvServerName!=value` or `pageItem[readOnly.type] = cgiEnvHttpHost=value` or `pageItem[readOnly.type] = cgiEnvHttpHost!=value` or `pageItem[readOnly.type] = item=value` or `pageItem[readOnly.type] = item!=value` or `pageItem[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `pageItem[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `pageItem[readOnly.type] = userPreference=value` or `pageItem[readOnly.type] = userPreference!=value` or `pageItem[readOnly.type] = textIsContainedInValue` or `pageItem[readOnly.type] = textIsNotContainedInValue` or `pageItem[readOnly.type] = text=value` or `pageItem[readOnly.type] = text!=value`);
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `pageItem[identification.type] = geocodedAddress` and (`pageItem[readOnly.type] = item=value` or `pageItem[readOnly.type] = item!=value` or `pageItem[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `pageItem[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `pageItem[readOnly.type] = itemIsNull` or `pageItem[readOnly.type] = itemIsNotNull` or `pageItem[readOnly.type] = itemIsZero` or `pageItem[readOnly.type] = itemIsNotZero` or `pageItem[readOnly.type] = itemIsNullOrZero` or `pageItem[readOnly.type] = itemIsNotNullAndNotZero` or `pageItem[readOnly.type] = itemContainsNoSpaces` or `pageItem[readOnly.type] = itemIsNumeric` or `pageItem[readOnly.type] = itemIsNotNumeric` or `pageItem[readOnly.type] = itemIsAlphanumeric` or `pageItem[readOnly.type] = itemIsInColonDelimitedList` or `pageItem[readOnly.type] = itemIsNotInColonDelimitedList` or `pageItem[readOnly.type] = textIsContainedInItem`);
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `pageItem[identification.type] = geocodedAddress` and (`pageItem[readOnly.type] = userPreference=value` or `pageItem[readOnly.type] = userPreference!=value`);
- `page` — `<INTEGER>`; —; Yes; —; —; —; `pageItem[identification.type] = geocodedAddress` and (`pageItem[readOnly.type] = currentPage=page` or `pageItem[readOnly.type] = currentPage!=page`);
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `pageItem[identification.type] = geocodedAddress` and (`pageItem[readOnly.type] = currentPageInList` or `pageItem[readOnly.type] = currentPageNotInList`);
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `pageItem[identification.type] = geocodedAddress` and (`pageItem[readOnly.type] = textIsContainedInItem` or `pageItem[readOnly.type] = textIsContainedInValue` or `pageItem[readOnly.type] = textIsNotContainedInValue` or `pageItem[readOnly.type] = text=value` or `pageItem[readOnly.type] = text!=value`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `pageItem[identification.type] = geocodedAddress` and (`pageItem[readOnly.type] = itemIsInColonDelimitedList` or `pageItem[readOnly.type] = itemIsNotInColonDelimitedList`);
- `readOnlyHtmlAttributes` — `<STRING>`; —; No; —; —; maxLength=4000; `pageItem[identification.type] = geocodedAddress` and `pageItem[readOnly.type] is present`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;
- `sessionStateProtection` — `<STRING>`; —; Yes; `unrestricted`; `<enum:[unrestricted:"Unrestricted", checksumRequiredAppLevel:"Checksum Required - Application Level", checksumRequiredUserLevel:"Checksum Required - User Level", checksumRequiredSessionLevel:"Checksum Required - Session Level", restricted:"Restricted - May not be set from browser"]>`; —; —;
- `restrictedChars` — `<STRING>`; —; No; —; `<enum:[alphanumWithSpace:"Allowlist for a-Z, 0-9 and space", webSafe:"Blocklist HTML command characters (")", noSpecialChar:"Blocklist &"/\;,*|=% and --", noSpecialCharNoNewline:"Blocklist &"/\;,*|=% or -- and new line"]>`; internalValues=workspaceSchema:"Workspace Schema", workspaceUserSchema:"Workspace User Schema", workspaceUserSchemaId:"Workspace User Schema ID"; —;

### help

- `inlineHelpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `helpText` — `<STRING>`; Enter help text for this item. The help text may be used to provide field level context sensitive help.; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### lov

- `type` — `<STRING>`; —; Conditional; —; `<enum:[sharedComponent:"Shared Component", sqlQuery:"SQL Query", staticValues:"Static Values", functionBody:"Function Body returning SQL Query"]>`; requiredWhen=pageItem[identification.type] requires feature LOV; `pageItem[identification.type] satisfies: Has List of Values`;
- `lov` — `<@lov>`; —; Yes; —; —; lovType=COMPONENT; `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] = sharedComponent`;
- `sqlQuery` — `<STRING>`; Enter the SQL query definition to populate this list of values. Generally list of value queries are of the form:  select [displayValue],        [returnValue]   from ...  where ...  order by ...  Each column selected must have a unique name or alias. Oracle recommends using an alias on any column that includes an SQL expression. Note: When defining a Popup LOV item type, if you would like to display multiple columns in the popup, you must instead define your List of Values in Shared Components, with the required additional metadata. Inline list of values can only be used to display single columns for Popup LOVs.; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] = sqlQuery`;
- `staticValues` — `<STRING>`; —; Yes; `STATIC:Display1\;Return1,Display2\;Return2`; —; multiline, fenceLanguage=none, maxLength=4000; `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] = staticValues`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] = functionBody` and `pageItem[lov.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] = functionBody` and `pageItem[lov.language] = javaScript-mle [explicit]`;
- `displayNullValue` — `<BOOLEAN>`; —; Yes; `true`; —; —; `pageItem[identification.type] satisfies: Has LOV Display Null Attributes` and `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] is present`;
- `nullDisplayValue` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has LOV Display Null Attributes` and `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] is present` and `pageItem[lov.displayNullValue] = true [explicit]`;
- `nullReturnValue` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has LOV Display Null Attributes` and `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] is present` and `pageItem[lov.displayNullValue] = true [explicit]`;

### cascadingLov

- `parentItems` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255, textCase=UPPER; `pageItem[identification.type] satisfies: Has Cascading LOV Attributes` and `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] is present` and `pageItem[lov.type] != staticValues`;
- `itemsToSubmit` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000, textCase=UPPER; `pageItem[identification.type] satisfies: Has Cascading LOV Attributes` and `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] is present` and `pageItem[lov.type] != staticValues` and `pageItem[cascadingLov.parentItems] is present`;
- `parentRequired` — `<BOOLEAN>`; —; Yes; `true`; —; —; `pageItem[identification.type] satisfies: Has Cascading LOV Attributes` and `pageItem[identification.type] satisfies: Has List of Values` and `pageItem[lov.type] is present` and `pageItem[lov.type] != staticValues` and `pageItem[cascadingLov.parentItems] is present`;

### genAI

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `pageItem[identification.type] satisfies: Configurable "AI Enabled"`;

### multipleValues

- `type` — `<STRING>`; —; Yes; `delimitedList`; `<enum:[delimitedList:"Delimited List", jsonArray:"JSON Array"]>`; —; `pageItem[identification.type] satisfies: Always Multiple Values`;

### layout

- `alignment` — `<STRING>`; —; Yes; `leftCenter`; `<enum:[center:"Center", centerBottom:"Center bottom", centerCenter:"Center center", centerTop:"Center top", left:"Left", leftBottom:"Left bottom", leftCenter:"Left center", leftTop:"Left top", right:"Right", rightBottom:"Right bottom", rightCenter:"Right center", rightTop:"Right top"]>`; —; `pageItem[identification.type] satisfies: Has Element Attributes`;

### appearance

- `icon` — `<STRING>`; Enter the classes for the icon you want to add to the component. You may add multiple classes by separating them with spaces.         If your theme uses Font APEX then review the Universal Theme Sample Application to view available icons and modifiers.         Note: This icon will be displayed inside of the item, not as part of the label. (help links: https://oracleapex.com/ut) [original linked help: {"en":"<p>Enter the classes for the icon you want to add to the component. You may add multiple classes by separating them with spaces.</p>\\n        <p>If your theme uses Font APEX then review the <a rel=\\"noopener noreferrer external\\" target=\\"_blank\\" href=\\"https://oracleapex.com/ut\\">Universal Theme Sample Application</a> to view available icons and modifiers.</p>\\n        <p>Note: This icon will be displayed inside of the item, not as part of the label.</p>"}]; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Icon Attribute`;
- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Format Mask Date Only` or `pageItem[identification.type] satisfies: Format Mask Number Only`;
- `width` — `<NUMBER>`; —; No; —; —; —; `pageItem[identification.type] satisfies: Has Width Attributes`;
- `height` — `<NUMBER>`; —; No; —; —; —; `pageItem[identification.type] satisfies: Has Height Attribute`;
- `valuePlaceholder` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Placeholder Attribute`;

### validation

- `maxLength` — `<NUMBER>`; —; No; —; —; —; `pageItem[identification.type] satisfies: Has Width Attributes`;

### advanced

- `cssClasses` — `<STRING>`; Enter classes to add to this component. You may add multiple classes by separating them with spaces.         Note: These CSS classes will be applied to the HTML form element tag.; No; —; —; acceptsArray, maxLength=255; `pageItem[identification.type] satisfies: Has Element Attributes`;
- `customAttributes` — `<STRING>`; Enter additional attributes to be included in the form element HTML tag. The size and id HTML attributes are generated and therefore should not be supplied. For the class HTML attribute it is better to use the dedicated CSS Classes attribute instead.; No; —; —; maxLength=2000; `pageItem[identification.type] satisfies: Has Element Attributes`;
- `optionHtmlAttributes` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `pageItem[identification.type] satisfies: Has Element Option Attribute`;
- `preText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `pageItem[identification.type] satisfies: Has Element Attributes`;
- `postText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `pageItem[identification.type] satisfies: Has Element Attributes`;
- `initJavaScriptFunction` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; `pageItem[identification.type] satisfies: Has "Initialization JavaScript Code" Attribute`;

### quickPicks

- `type` — `<STRING>`; —; No; —; `<enum:[static:"Static", sharedLov:"Shared List of Values", sqlQuery:"SQL Query"]>`; —; `pageItem[identification.type] satisfies: Has Quick Pick Attributes`;
- `label1` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `value1` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `label2` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `value2` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `label3` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `value3` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `label4` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `value4` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `label5` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `value5` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `label6` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `value6` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `label7` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `value7` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `label8` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `value8` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `label9` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `value9` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `label10` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `value10` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = static`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] = sqlQuery`;
- `maxDisplayedEntries` — `<INTEGER>`; —; No; —; —; —; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and (`pageItem[quickPicks.type] = sharedLov` or `pageItem[quickPicks.type] = sqlQuery`);
- `linkAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] satisfies: Has Quick Pick Attributes` and `pageItem[quickPicks.type] is present`;

### security

- `encryptSessionState` — `<BOOLEAN>`; —; Yes; `true`; —; —; `pageItem[identification.type] satisfies: Has Encrypt Session State Attribute`;
- `escapeSpecialChars` — `<BOOLEAN>`; —; Yes; `true`; —; —; `pageItem[identification.type] satisfies: Has Escape Special Characters Attribute`;


## Additional pre-filter condition context

These original merged conditions are retained for reference. They include unfiltered alternatives and do not establish applicability to the selected plug-in.

### appearance

- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; `pageItem[identification.type] = geocodedAddress` or `pageItem[identification.type] satisfies: Format Mask Date Only` or `pageItem[identification.type] satisfies: Format Mask Number Only`;
