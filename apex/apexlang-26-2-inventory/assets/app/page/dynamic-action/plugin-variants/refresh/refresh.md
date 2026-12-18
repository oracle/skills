# plugin-variants/refresh

- componentType: `action`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name of the action. This helps to identify what the action does in Page Designer.; No; —; —; maxLength=255; —;
- `action` — `<STRING>`; —; Yes; —; `<enum:[refresh:"Refresh"]>`; —; —;

### settings

- `maintainPagination` — `<BOOLEAN>`; Controls the pagination and scroll behavior on refresh (currently only supported by Interactive Reports). Available options include:  Off - Report will return to page 1 of pagination / top of page after refresh (default behavior). On - Keep pagination and scroll on refresh for Interactive Reports. ; Yes; `false`; —; —; —;

### genAI

- `agent` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; `action[identification.action] satisfies: Configurable "AI Enabled"` and `action[genAI.enabled] = true` or `?`;
- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; `action[identification.action] satisfies: Configurable "AI Enabled"` and `action[genAI.enabled] = true` and `action[genAI.agent] is absent` or `?`;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `action[identification.action] satisfies: Configurable "AI System Prompt"` and `action[identification.action] satisfies: Configurable "AI Enabled"` and `action[genAI.enabled] = true` and `action[genAI.agent] is absent` or `?`;
- `welcomeMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `action[identification.action] satisfies: Requires AI Chat Widget` and `action[identification.action] satisfies: Configurable "AI Enabled"` and `action[genAI.enabled] = true` and `action[genAI.agent] is absent` or `?`;
- `itemsToSubmit` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000, textCase=UPPER; `action[identification.action] satisfies: Configurable "AI Enabled"` and `action[genAI.enabled] = true` or `?`;

### affectedElements

- `selectionType` — `<STRING>`; —; Yes; —; `<enum:[items:"Item(s)", button:"Button", region:"Region", columns:"Column(s)", domObject:"DOM Object", jquerySelector:"jQuery Selector", javaScriptExpression:"JavaScript Expression", triggeringElement:"Triggering Element", eventSource:"Event Source"]>`; requiredWhen=action[identification.action] requires feature REQUIRED, deprecatedValues=domObject; `action[identification.action] = refresh` or `action[identification.action] satisfies: For Button`;
- `region` — `<@region>`; —; Yes; —; —; lovType=COMPONENT; `action[affectedElements.selectionType] = region` and (`action[identification.action] = refresh` or `action[identification.action] satisfies: For Button`);
- `columns` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000, textCase=UPPER; `action[affectedElements.selectionType] = columns` and `?` and (`dynamicAction[when.selectionType] = columns` and `dynamicAction[when.interactiveGrid] is present` and (`action[identification.action] = refresh` or `action[identification.action] satisfies: For Button`) or `dynamicAction[when.selectionType] = region` and `dynamicAction[when.region] is present` and (`action[identification.action] = refresh` or `action[identification.action] satisfies: For Button`));
- `button` — `<@button>`; —; Yes; —; —; lovType=COMPONENT; `action[affectedElements.selectionType] = button` and (`action[identification.action] = refresh` or `action[identification.action] satisfies: For Button`);
- `items` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000, textCase=UPPER; `action[affectedElements.selectionType] = items` and (`action[identification.action] = refresh` or `action[identification.action] satisfies: For Button`);
- `domObject` — `<STRING>`; —; Yes; —; —; maxLength=4000; `action[affectedElements.selectionType] = domObject` and (`action[identification.action] = refresh` or `action[identification.action] satisfies: For Button`);
- `jquerySelector` — `<STRING>`; —; Yes; —; —; maxLength=4000; `action[affectedElements.selectionType] = jquerySelector` and (`action[identification.action] = refresh` or `action[identification.action] satisfies: For Button`);
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; `action[affectedElements.selectionType] = javaScriptExpression` and (`action[identification.action] = refresh` or `action[identification.action] satisfies: For Button`);

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `event` — `<@dynamicAction>`; —; Yes; —; —; lovType=COMPONENT; —;
- `fireWhenEventResultIs` — `<STRING>`; —; Yes; `true`; `<enum:[true:"True", false:"False"]>`; —; —;
- `fireOnInit` — `<BOOLEAN>`; —; Yes; `true`; —; —; `dynamicAction[when.event] != ready [explicit]`;

### clientSideCondition

- `type` — `<STRING>`; Specify a client-side condition, to control whether the action fires.; No; —; `<enum:[item=value:"Item = Value", item!=value:"Item != Value", item>value:"Item > Value", item>=value:"Item >= Value", item<value:"Item < Value", item<=value:"Item <= Value", itemIsNull:"Item is null", itemIsNotNull:"Item is not null", itemIsInList:"Item is in list", itemIsNotInList:"Item is not in list", jsExpression:"JavaScript expression"]>`; —; `?`;
- `item` — `<STRING>`; Enter the page item used in this condition. You can type in the name or pick from the list of available items.; Yes; —; —; maxLength=4000, textCase=UPPER; `?`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `?` and (`dynamicAction[when.selectionType] = columns` and `dynamicAction[when.interactiveGrid] is present` and (`action[clientSideCondition.type] = itemColumn=value` or `action[clientSideCondition.type] = itemColumn!=value` or `action[clientSideCondition.type] = itemColumn>value` or `action[clientSideCondition.type] = itemColumn>=value` or `action[clientSideCondition.type] = itemColumn<value` or `action[clientSideCondition.type] = itemColumn<=value`) or `dynamicAction[when.selectionType] = region` and (`action[clientSideCondition.type] = itemColumn=value` or `action[clientSideCondition.type] = itemColumn!=value` or `action[clientSideCondition.type] = itemColumn>value` or `action[clientSideCondition.type] = itemColumn>=value` or `action[clientSideCondition.type] = itemColumn<value` or `action[clientSideCondition.type] = itemColumn<=value`)) or `?`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `?` and (`dynamicAction[when.selectionType] = columns` and `dynamicAction[when.interactiveGrid] is present` and (`action[clientSideCondition.type] = itemColumnIsInList` or `action[clientSideCondition.type] = itemColumnIsNotInList`) or `dynamicAction[when.selectionType] = region` and (`action[clientSideCondition.type] = itemColumnIsInList` or `action[clientSideCondition.type] = itemColumnIsNotInList`)) or `?`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; `?` and `action[clientSideCondition.type] = jsExpression` and (`dynamicAction[when.selectionType] = columns` and `dynamicAction[when.interactiveGrid] is present` or `dynamicAction[when.selectionType] = region`) or `?`;
- `type` — `<STRING>`; Specify a client-side condition, to control whether the action fires.; No; —; `<enum:[itemColumn=value:"Item / Column = Value", itemColumn!=value:"Item / Column != Value", itemColumn>value:"Item / Column > Value", itemColumn>=value:"Item / Column >= Value", itemColumn<value:"Item / Column < Value", itemColumn<=value:"Item / Column <= Value", itemColumnIsNull:"Item / Column is null", itemColumnIsNotNull:"Item / Column is not null", itemColumnIsInList:"Item / Column is in list", itemColumnIsNotInList:"Item / Column is not in list", jsExpression:"JavaScript expression"]>`; —; `?` and (`dynamicAction[when.selectionType] = columns` and `dynamicAction[when.interactiveGrid] is present` or `dynamicAction[when.selectionType] = region`);
- `componentType` — `<STRING>`; —; Yes; `column`; `<enum:[item:"Item", column:"Column"]>`; —; `?` and (`dynamicAction[when.selectionType] = columns` and `dynamicAction[when.interactiveGrid] is present` and (`action[clientSideCondition.type] = itemColumn=value` or `action[clientSideCondition.type] = itemColumn!=value` or `action[clientSideCondition.type] = itemColumn>value` or `action[clientSideCondition.type] = itemColumn>=value` or `action[clientSideCondition.type] = itemColumn<value` or `action[clientSideCondition.type] = itemColumn<=value` or `action[clientSideCondition.type] = itemColumnIsNull` or `action[clientSideCondition.type] = itemColumnIsNotNull` or `action[clientSideCondition.type] = itemColumnIsInList` or `action[clientSideCondition.type] = itemColumnIsNotInList`) or `dynamicAction[when.selectionType] = region` and (`action[clientSideCondition.type] = itemColumn=value` or `action[clientSideCondition.type] = itemColumn!=value` or `action[clientSideCondition.type] = itemColumn>value` or `action[clientSideCondition.type] = itemColumn>=value` or `action[clientSideCondition.type] = itemColumn<value` or `action[clientSideCondition.type] = itemColumn<=value` or `action[clientSideCondition.type] = itemColumnIsNull` or `action[clientSideCondition.type] = itemColumnIsNotNull` or `action[clientSideCondition.type] = itemColumnIsInList` or `action[clientSideCondition.type] = itemColumnIsNotInList`));
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `?` and `action[clientSideCondition.componentType] = item [explicit]` and (`dynamicAction[when.selectionType] = columns` and `dynamicAction[when.interactiveGrid] is present` and (`action[clientSideCondition.type] = itemColumn=value` or `action[clientSideCondition.type] = itemColumn!=value` or `action[clientSideCondition.type] = itemColumn>value` or `action[clientSideCondition.type] = itemColumn>=value` or `action[clientSideCondition.type] = itemColumn<value` or `action[clientSideCondition.type] = itemColumn<=value` or `action[clientSideCondition.type] = itemColumnIsNull` or `action[clientSideCondition.type] = itemColumnIsNotNull` or `action[clientSideCondition.type] = itemColumnIsInList` or `action[clientSideCondition.type] = itemColumnIsNotInList`) or `dynamicAction[when.selectionType] = region` and (`action[clientSideCondition.type] = itemColumn=value` or `action[clientSideCondition.type] = itemColumn!=value` or `action[clientSideCondition.type] = itemColumn>value` or `action[clientSideCondition.type] = itemColumn>=value` or `action[clientSideCondition.type] = itemColumn<value` or `action[clientSideCondition.type] = itemColumn<=value` or `action[clientSideCondition.type] = itemColumnIsNull` or `action[clientSideCondition.type] = itemColumnIsNotNull` or `action[clientSideCondition.type] = itemColumnIsInList` or `action[clientSideCondition.type] = itemColumnIsNotInList`));
- `column` — `<STRING>`; —; Yes; —; —; maxLength=4000; `?` and `action[clientSideCondition.componentType] = column [explicit]` and (`dynamicAction[when.selectionType] = columns` and `dynamicAction[when.interactiveGrid] is present` and (`action[clientSideCondition.type] = itemColumn=value` or `action[clientSideCondition.type] = itemColumn!=value` or `action[clientSideCondition.type] = itemColumn>value` or `action[clientSideCondition.type] = itemColumn>=value` or `action[clientSideCondition.type] = itemColumn<value` or `action[clientSideCondition.type] = itemColumn<=value` or `action[clientSideCondition.type] = itemColumnIsNull` or `action[clientSideCondition.type] = itemColumnIsNotNull` or `action[clientSideCondition.type] = itemColumnIsInList` or `action[clientSideCondition.type] = itemColumnIsNotInList`) or `dynamicAction[when.selectionType] = region` and (`action[clientSideCondition.type] = itemColumn=value` or `action[clientSideCondition.type] = itemColumn!=value` or `action[clientSideCondition.type] = itemColumn>value` or `action[clientSideCondition.type] = itemColumn>=value` or `action[clientSideCondition.type] = itemColumn<value` or `action[clientSideCondition.type] = itemColumn<=value` or `action[clientSideCondition.type] = itemColumnIsNull` or `action[clientSideCondition.type] = itemColumnIsNotNull` or `action[clientSideCondition.type] = itemColumnIsInList` or `action[clientSideCondition.type] = itemColumnIsNotInList`));

### serverSideCondition

- `type` — `<STRING>`; Select a condition type to be met in order for this action to be active.; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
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

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### genAI

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `action[identification.action] satisfies: Configurable "AI Enabled"`;

### execution

- `stopExecutionOnError` — `<BOOLEAN>`; —; Yes; `true`; —; —; `action[identification.action] satisfies: Has "Stop Execution on Error" Attribute`;
- `waitForResult` — `<BOOLEAN>`; —; Yes; `true`; —; —; `action[identification.action] satisfies: Has "Wait For Result" Attribute`;

### advanced

- `initJavaScriptFunction` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; `action[identification.action] satisfies: Has "Initialization JavaScript Code" Attribute`;
