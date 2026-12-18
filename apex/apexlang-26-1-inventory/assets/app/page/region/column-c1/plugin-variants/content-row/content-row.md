# plugin-variants/contentRow

- componentType: `column`
- identifierRequired: true
- identifierProperty: `columnName`
- appliesWhen: `region[identification.type] = interactiveReport`

## Properties

### identification (direct group)

- `columnName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=128; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[contentRow]>`; —; —;

### settings

- `overline` — `<STRING>`; Enter some text and/or column substitution strings to display at the top of each row above the title and description.; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `title` — `<STRING>`; Enter some text and/or column substitution strings to be used as the title in each row.; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `description` — `<STRING>`; Enter some text and/or column substitution strings to be used as the description in each row.; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `miscellaneous` — `<STRING>`; Enter miscellaneous content such as additional text and/or column substitution strings to display in each row.; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;
- `displayAvatar` — `<BOOLEAN>`; Specify whether to display or hide the avatar for each row. When set to Yes, an avatar will be displayed with the assigned image, icon, or initials. When set to No, no avatar will be displayed.; Yes; `false`; —; —; —;
- `displayBadge` — `<BOOLEAN>`; Specify whether to display or hide the badge for each row. When set to Yes, a badge will be displayed in each row. When set to No, no badge will be displayed.; Yes; `false`; —; —; —;
- `itemCssClasses` — `<STRING>`; Enter CSS classes to add to the items. You may add multiple classes by separating them with a space.; No; —; —; maxLength=4000; —;
- `format` — `<STRING>`; —; Yes; `markdown`; `<enum:[html:"HTML", markdown:"Markdown"]>`; —; ?;

### rowSelection

- `enableMultiSelect` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `showSelectAll` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[rowSelection.enableMultiSelect] = true [explicit]`;
- `hideControl` — `<BOOLEAN>`; —; Yes; `false`; —; —; ?;
- `currentSelectionPageItem` — `<STRING>`; —; No; —; —; maxLength=255, textCase=UPPER; ?;

### heading

- `heading` — `<STRING>`; —; Yes; —; —; maxLength=4000; ?;
- `alternativeLabel` — `<STRING>`; Enter the alternative label to use in dialogs and in various column heading placements.         Use an alternative label when the heading contains extra formatting, such as HTML tags, which do not display properly.; No; —; —; maxLength=4000; ?;
- `alignment` — `<STRING>`; —; Yes; `start`; `<enum:[start:"start", center:"center", end:"end"]>`; —; ?;

### plugin-avatar

- `type` — `<STRING>`; Select the type of content that will be displayed in the avatar.; Yes; `icon`; `<enum:[image:"Image", initials:"Initials", icon:"Icon"]>`; maxLength=4000; `column[settings.displayAvatar] = true [explicit]`;
- `image` — `<COMPLEX>`; Use the Media popup dialog to select a source for the avatar image.  Available options include:  URL BLOB Column URL Column ; Yes; —; —; complexFields={type:STRING [required, values=[url, urlColumn, blobColumn]], url:STRING [required when type [present] = url, maxLength=4000], urlColumn:STRING [required when type [present] = urlColumn], blobColumn:STRING [required when type [present] = blobColumn], filenameColumn:STRING [optional when type [present] = blobColumn], mimeTypeColumn:STRING [optional when type [present] = blobColumn], lastUpdatedColumn:STRING [optional when type [present] = blobColumn]}; `column[settings.displayAvatar] = true [explicit]` and `column[plugin-avatar.type] = image [explicit]`;
- `initials` — `<STRING>`; Select the source column to be displayed within each avatar. Only varchar2 data types are supported.; Yes; —; —; maxLength=128; `column[settings.displayAvatar] = true [explicit]` and `column[plugin-avatar.type] = initials [explicit]`;
- `icon` — `<STRING>`; Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the avatar.; Yes; `fa-user`; —; maxLength=4000; `column[settings.displayAvatar] = true [explicit]` and `column[plugin-avatar.type] = icon [explicit]`;
- `description` — `<STRING>`; Enter a short description of the image or select a source column from the quick pick options. This will be used as alt text for the avatar image.; No; —; —; maxLength=4000; `column[settings.displayAvatar] = true [explicit]`;
- `shape` — `<STRING>`; Select the shape of the avatar. Default inherits the shape set by the containing template.; Yes; `rounded`; `<enum:[rounded:"Rounded", circular:"Circular", square:"Square", noShape:"No Shape"]>`; maxLength=4000; `column[settings.displayAvatar] = true [explicit]`;
- `size` — `<STRING>`; Set the size of the avatar. The default inherits the sizing set by the containing template.; No; —; `<enum:[extraExtraSmall:"Extra Extra Small", extraSmall:"Extra Small", small:"Small", medium:"Medium", large:"Large", extraLarge:"Extra Large", extraExtraLarge:"Extra Extra Large"]>`; maxLength=4000; `column[settings.displayAvatar] = true [explicit]`;
- `cssClasses` — `<STRING>`; Enter CSS classes to add to the visual. You may add multiple classes by separating them with a space.; No; —; —; maxLength=4000; `column[settings.displayAvatar] = true [explicit]`;

### singleRowView

- `useColumnHeading` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `label` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[singleRowView.useColumnHeading] = false [explicit]`;

### plugin-badge

- `label` — `<STRING>`; Enter a value for the badge label or select a source column from the quick pick options.; Yes; —; —; maxLength=4000; `column[settings.displayBadge] = true [explicit]`;
- `value` — `<STRING>`; Select a source column for the badge value.; Yes; —; —; maxLength=128; `column[settings.displayBadge] = true [explicit]`;
- `state` — `<STRING>`; Select the source column for the state of the badge. Substitute column value with "danger", "warning", "success" or "info" for default styling.; No; —; —; maxLength=128; `column[settings.displayBadge] = true [explicit]`;
- `icon` — `<STRING>`; Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the badge.; No; —; —; maxLength=4000; `column[settings.displayBadge] = true [explicit]`;
- `displayLabel` — `<BOOLEAN>`; Specify whether to display or hide the badge label. When set to Yes, the badge label will be displayed in addition to the badge value. When set to No, only the badge value will be displayed.; Yes; `false`; —; —; `column[settings.displayBadge] = true [explicit]`;
- `style` — `<STRING>`; Select the badge style. Default inherits the style set by the containing template.; No; —; `<enum:[subtle:"Subtle", outline:"Outline"]>`; maxLength=4000; `column[settings.displayBadge] = true [explicit]`;
- `shape` — `<STRING>`; Select the shape of the badge. Default inherits the shape set by the containing template.; No; —; `<enum:[rounded:"Rounded", circular:"Circular", square:"Square", noShape:"No Shape"]>`; maxLength=4000; `column[settings.displayBadge] = true [explicit]`;
- `size` — `<STRING>`; Set the size of the badge. The default inherits the sizing set by the containing template.; No; —; `<enum:[small:"Small", medium:"Medium", large:"Large"]>`; maxLength=4000; `column[settings.displayBadge] = true [explicit]`;
- `columnWidth` — `<STRING>`; Set the width of the content row columns. Default width is medium.; Yes; `medium`; `<enum:[small:"Small", medium:"Medium", large:"Large", auto:"Auto"]>`; maxLength=4000; `column[settings.displayBadge] = true [explicit]`;
- `position` — `<STRING>`; Positions the Badge column to either the "Start" or "End" of the row.; No; —; `<enum:[end:"End"]>`; maxLength=4000; `column[settings.displayBadge] = true [explicit]`;
- `alignment` — `<STRING>`; Changes the alignment of the badge within its column.; No; —; `<enum:[center:"Center", end:"End"]>`; maxLength=4000; `column[settings.displayBadge] = true [explicit]`;

### lov

- `lov` — `<@lov>`; —; Yes; —; —; lovType=COMPONENT; ?;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; ?;
- `columnAlignment` — `<STRING>`; —; Yes; `start`; `<enum:[start:"start", center:"center", end:"end"]>`; —; ?;
- `group` — `<@columnGroup>`; —; No; —; —; lovType=COMPONENT; ?;

### accessibility

- `valueIdentifiesRow` — `<BOOLEAN>`; —; Yes; `false`; —; —; ?;
- `imageDescription` — `<STRING>`; —; No; —; —; maxLength=255; ?;

### appearance

- `cssClasses` — `<STRING>`; Enter CSS classes to apply to each cell in this column. You may add multiple classes by separating them with spaces.; No; —; —; acceptsArray, maxLength=255; ?;
- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; ?;
- `backgroundColor` — `<STRING>`; —; No; —; —; maxLength=255; ?;
- `foregroundColor` — `<STRING>`; —; No; —; —; maxLength=255; ?;
- `barWidth` — `<INTEGER>`; —; No; —; —; —; ?;
- `viewFileAs` — `<STRING>`; —; Yes; `attachment`; `<enum:[attachment:"Attachment", inline:"Inline"]>`; —; ?;
- `downloadText` — `<STRING>`; —; No; —; —; maxLength=255; ?;

### blobAttributes

- `tableOwner` — `<STRING>`; —; No; —; —; —; ?;
- `tableName` — `<STRING>`; —; Yes; —; —; —; ?;
- `blobColumn` — `<STRING>`; —; Yes; —; —; —; ?;
- `primaryKeyColumn1` — `<STRING>`; —; Yes; —; —; —; ?;
- `primaryKeyColumn2` — `<STRING>`; —; No; —; —; —; ?;
- `mimeTypeColumn` — `<STRING>`; —; No; —; —; —; ?;
- `filenameColumn` — `<STRING>`; —; No; —; —; —; ?;
- `lastUpdatedColumn` — `<STRING>`; —; No; —; —; —; ?;
- `charSetColumn` — `<STRING>`; —; No; —; —; —; ?;

### link

- `target` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; ?;
- `target` — `<COMPLEX>`; —; Yes; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; ?;
- `linkText` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[link.target] is present`;
- `linkAttributes` — `<STRING>`; —; No; —; —; maxLength=4000; `column[link.target] is present`;

### columnFormatting

- `htmlExpression` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; ?;

### source

- `primaryKey` — `<BOOLEAN>`; —; Yes; `false`; —; —; ?;
- `dataType` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `availableOnClient` — `<BOOLEAN>`; —; Yes; `false`; —; —; `column[source.primaryKey] = false [explicit]` and `?`;
- `valueProtected` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[source.primaryKey] = false [explicit]` and `?` and `column[source.availableOnClient] = true [explicit]`;
- `timezoneAware` — `<STRING>`; —; Yes; `N`; —; —; `column[source.dataType] = DATE`;

### columnFilter

- `type` — `<STRING>`; —; Yes; `defaultBasedOnColumnType`; `<enum:[none:"None", defaultBasedOnColumnType:"Default Based on Column Type", definedLovExactMatch:"Use Defined List of Values to Filter Exact Match", definedLovWordContains:"Use Defined List of Values to Filter Word Contains", namedLovExactMatch:"Use Named List of Values to Filter Exact Match", namedLovWordContains:"Use Named List of Values to Filter Word Contains"]>`; —; ?;
- `namedLov` — `<@lov>`; —; Yes; —; —; lovType=COMPONENT; `column[columnFilter.type] = namedLovExactMatch [explicit]` or `column[columnFilter.type] = namedLovWordContains [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `column[columnFilter.type] = definedLovExactMatch [explicit]` or `column[columnFilter.type] = definedLovWordContains [explicit]`;
- `dateRanges` — `<STRING>`; —; Yes; `all`; `<enum:[all:"All", past:"Past", future:"Future"]>`; —; `column[source.dataType] = DATE` and `column[columnFilter.type] = defaultBasedOnColumnType [explicit]`;
- `type` — `<STRING>`; —; Yes; `namedLovExactMatch`; `<enum:[none:"None", defaultBasedOnColumnType:"Default Based on Column Type", definedLovExactMatch:"Use Defined List of Values to Filter Exact Match", definedLovWordContains:"Use Defined List of Values to Filter Word Contains", namedLovExactMatch:"Use Named List of Values to Filter Exact Match", namedLovWordContains:"Use Named List of Values to Filter Word Contains"]>`; —; ?;

### advanced

- `htmlDomId` — `<STRING>`; Enter the DOM ID for the column. If defined, the DOM ID is used as the ID for the corresponding table header (TH) cell, and as the HEADERS value for corresponding table data (TD) cells. The DOM ID can be useful when developing custom JavaScript behavior, or custom style for the column. If the DOM ID is not defined, the table generates an internal ID for these attribute values.; No; —; —; maxLength=255, metadataValidation=`{"regExp":"^[^:/,+?^'\" \t\n\r]+$","error":{"en":"Value can not contain whitespace, comma, single quote, double quote or characters :, /, +,?, ^"}}`; ?;
- `endUserAlias` — `<STRING>`; —; No; —; —; maxLength=10, textCase=UPPER, metadataValidation=`{"regExp":"^[ABCDEFGHIJKLMNOPQRSTUVWXYZ]{1,2}$","error":{"en":"Alias is invalid. Must be up to two alphabetic uppercase characters."}}`; —;

### genAI

- `columnContext` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `attributes[genAI.naturalLanguageSupport] = true [explicit]`;
- `referenceDataType` — `<STRING>`; —; No; —; `<enum:[sharedComponent:"Shared Component", sqlQuery:"SQL Query", staticValues:"Static Values"]>`; —; `attributes[genAI.naturalLanguageSupport] = true [explicit]`;
- `lov` — `<@lov>`; —; Yes; —; —; lovType=COMPONENT; `attributes[genAI.naturalLanguageSupport] = true [explicit]` and `column[genAI.referenceDataType] = sharedComponent`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `attributes[genAI.naturalLanguageSupport] = true [explicit]` and `column[genAI.referenceDataType] = sqlQuery`;
- `staticValues` — `<STRING>`; —; Yes; `STATIC:Display1\;Return1,Display2\;Return2`; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[genAI.naturalLanguageSupport] = true [explicit]` and `column[genAI.referenceDataType] = staticValues`;

### enableUsersTo

- `hide` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `sort` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `filter` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `highlight` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `controlBreak` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `aggregate` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `compute` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `chart` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `groupBy` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;
- `pivot` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `column[serverSideCondition.type] = rowsReturned` or `column[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `column[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `column[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `column[serverSideCondition.type] = functionBody` and `column[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `column[serverSideCondition.type] = functionBody` and `column[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[serverSideCondition.type] = request=Value` or `column[serverSideCondition.type] = request!=Value` or `column[serverSideCondition.type] = requestIsContainedInValue` or `column[serverSideCondition.type] = requestIsNotContainedInValue` or `column[serverSideCondition.type] = currentLanguageIsContainedInValue` or `column[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `column[serverSideCondition.type] = currentLanguage!=value` or `column[serverSideCondition.type] = currentLanguage=value` or `column[serverSideCondition.type] = cgiEnvDadName=value` or `column[serverSideCondition.type] = cgiEnvDadName!=value` or `column[serverSideCondition.type] = cgiEnvServerName=value` or `column[serverSideCondition.type] = cgiEnvServerName!=value` or `column[serverSideCondition.type] = cgiEnvHttpHost=value` or `column[serverSideCondition.type] = cgiEnvHttpHost!=value` or `column[serverSideCondition.type] = item=value` or `column[serverSideCondition.type] = item!=value` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `column[serverSideCondition.type] = textIsContainedInValue` or `column[serverSideCondition.type] = textIsNotContainedInValue` or `column[serverSideCondition.type] = text=value` or `column[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `column[serverSideCondition.type] = item=value` or `column[serverSideCondition.type] = item!=value` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `column[serverSideCondition.type] = itemIsNull` or `column[serverSideCondition.type] = itemIsNotNull` or `column[serverSideCondition.type] = itemIsZero` or `column[serverSideCondition.type] = itemIsNotZero` or `column[serverSideCondition.type] = itemIsNullOrZero` or `column[serverSideCondition.type] = itemIsNotNullAndNotZero` or `column[serverSideCondition.type] = itemContainsNoSpaces` or `column[serverSideCondition.type] = itemIsNumeric` or `column[serverSideCondition.type] = itemIsNotNumeric` or `column[serverSideCondition.type] = itemIsAlphanumeric` or `column[serverSideCondition.type] = itemIsInColonDelimitedList` or `column[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `column[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `column[serverSideCondition.type] = userPreference=value` or `column[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `column[serverSideCondition.type] = currentPage=page` or `column[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `column[serverSideCondition.type] = currentPageInList` or `column[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[serverSideCondition.type] = textIsContainedInItem` or `column[serverSideCondition.type] = textIsContainedInValue` or `column[serverSideCondition.type] = textIsNotContainedInValue` or `column[serverSideCondition.type] = text=value` or `column[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `column[serverSideCondition.type] = itemIsInColonDelimitedList` or `column[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;
- `escapeSpecialChars` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; ?;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
