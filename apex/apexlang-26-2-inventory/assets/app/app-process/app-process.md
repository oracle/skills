# appProcess

- componentType: `appProcess`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/app-processes.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name of the process for easy identification by developers.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; `executeCode`; `<enum:[executeCode:"PE.PROPERTY.APP_PROCESS_TYPE.LOV.NATIVE_PLSQL.D"]>`; —; —;

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL"]>`; —; `appProcess[identification.type] = executeCode [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `appProcess[identification.type] = executeCode [explicit]` and `appProcess[source.location] = localDatabase [explicit]`;
- `plsqlCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `appProcess[identification.type] = executeCode [explicit]` and `appProcess[source.location] = localDatabase [explicit]` and `appProcess[source.language] = plsql [explicit]`;
- `javaScriptCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `appProcess[identification.type] = executeCode [explicit]` and `appProcess[source.location] = localDatabase [explicit]` and `appProcess[source.language] = javaScript-mle [explicit]`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `appProcess[identification.type] = executeCode [explicit]` and `appProcess[source.location] = restEnabledSql [explicit]`;
- `plsqlCode` — `<STRING>`; Enter the PL/SQL code to be executed on the remote database.; Yes; —; —; multiline, fenceLanguage=plsql; `appProcess[identification.type] = executeCode [explicit]` and `appProcess[source.location] = restEnabledSql [explicit]`;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `point` — `<STRING>`; —; Yes; `beforeHeader`; `<enum:[afterAuthentication:"After Authentication", newSession:"New Session", beforeHeader:"Before Header", afterHeader:"After Header", beforeRegions:"Before Regions", afterRegions:"After Regions", beforeFooter:"Before Footer", afterFooter:"After Footer", afterSubmit:"After Submit", processing:"Processing", ajaxCallback:"Ajax Callback"]>`; —; —;

### error

- `errorMessage` — `<STRING>`; Enter the error message for this process. This message displays if an unhandled exception is raised. After any error processing stops, a rollback is issued and an error message displays. Note: the SQL error message sqlerrm displays by default if On Error Page is defined as the error display location, there is no need to add #SQLERRM# to your error text. Error messages can include the following substitution strings:    #SQLERRM_TEXT#   Text of error message without the error number.   #SQLERRM#   Complete error message. ; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `displayLocation` — `<STRING>`; —; Yes; `inlineInNotification`; `<enum:[inlineInNotification:"Inline in Notification", onErrorPage:"On Error Page"]>`; —; `appProcess[execution.point] = afterSubmit [explicit]` or `appProcess[execution.point] = processing [explicit]`;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `appProcess[serverSideCondition.type] = rowsReturned` or `appProcess[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `appProcess[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `appProcess[serverSideCondition.type] = expression` and `appProcess[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `appProcess[serverSideCondition.type] = expression` and `appProcess[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `appProcess[serverSideCondition.type] = expression` and `appProcess[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `appProcess[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `appProcess[serverSideCondition.type] = functionBody` and `appProcess[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `appProcess[serverSideCondition.type] = functionBody` and `appProcess[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `appProcess[serverSideCondition.type] = request=Value` or `appProcess[serverSideCondition.type] = request!=Value` or `appProcess[serverSideCondition.type] = requestIsContainedInValue` or `appProcess[serverSideCondition.type] = requestIsNotContainedInValue` or `appProcess[serverSideCondition.type] = currentLanguageIsContainedInValue` or `appProcess[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `appProcess[serverSideCondition.type] = currentLanguage!=value` or `appProcess[serverSideCondition.type] = currentLanguage=value` or `appProcess[serverSideCondition.type] = cgiEnvDadName=value` or `appProcess[serverSideCondition.type] = cgiEnvDadName!=value` or `appProcess[serverSideCondition.type] = cgiEnvServerName=value` or `appProcess[serverSideCondition.type] = cgiEnvServerName!=value` or `appProcess[serverSideCondition.type] = cgiEnvHttpHost=value` or `appProcess[serverSideCondition.type] = cgiEnvHttpHost!=value` or `appProcess[serverSideCondition.type] = item=value` or `appProcess[serverSideCondition.type] = item!=value` or `appProcess[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `appProcess[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `appProcess[serverSideCondition.type] = textIsContainedInValue` or `appProcess[serverSideCondition.type] = textIsNotContainedInValue` or `appProcess[serverSideCondition.type] = text=value` or `appProcess[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `appProcess[serverSideCondition.type] = item=value` or `appProcess[serverSideCondition.type] = item!=value` or `appProcess[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `appProcess[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `appProcess[serverSideCondition.type] = itemIsNull` or `appProcess[serverSideCondition.type] = itemIsNotNull` or `appProcess[serverSideCondition.type] = itemIsZero` or `appProcess[serverSideCondition.type] = itemIsNotZero` or `appProcess[serverSideCondition.type] = itemIsNullOrZero` or `appProcess[serverSideCondition.type] = itemIsNotNullAndNotZero` or `appProcess[serverSideCondition.type] = itemContainsNoSpaces` or `appProcess[serverSideCondition.type] = itemIsNumeric` or `appProcess[serverSideCondition.type] = itemIsNotNumeric` or `appProcess[serverSideCondition.type] = itemIsAlphanumeric` or `appProcess[serverSideCondition.type] = itemIsInColonDelimitedList` or `appProcess[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `appProcess[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `appProcess[serverSideCondition.type] = userPreference=value` or `appProcess[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `appProcess[serverSideCondition.type] = currentPage=page` or `appProcess[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `appProcess[serverSideCondition.type] = currentPageInList` or `appProcess[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `appProcess[serverSideCondition.type] = textIsContainedInItem` or `appProcess[serverSideCondition.type] = textIsContainedInValue` or `appProcess[serverSideCondition.type] = textIsNotContainedInValue` or `appProcess[serverSideCondition.type] = text=value` or `appProcess[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `appProcess[serverSideCondition.type] = itemIsInColonDelimitedList` or `appProcess[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### subscription

- `master` — `<@appProcess>`; —; No; —; —; lovType=COMPONENT; —;
