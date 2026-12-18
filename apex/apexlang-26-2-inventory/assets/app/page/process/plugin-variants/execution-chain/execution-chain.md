# plugin-variants/executionChain

- componentType: `process`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### backgroundExecution

- `runInBackground` — `<BOOLEAN>`; Specify whether to execute this chain in the background.; Yes; `false`; —; —; —;
- `returnIdIntoItem` — `<STRING>`; Choose a page item to return the execution ID into. Based on the execution ID, the current status of the background execution can be fetched.; No; —; —; maxLength=4000, textCase=UPPER; `process[backgroundExecution.runInBackground] = true [explicit]`;
- `contextValueItem` — `<STRING>`; Pick a page item containing a Context Value to be passed to the background execution. The context value is available in the APEX_APPL_PAGE_BG_PROC_STATUS view, as well as in the record returned from APEX_BACKGROUND_PROCESS.GET_EXECUTION. When the Serialize switch is enabled, the context value will be used as the mutex for serialization, which means that executions with the same context value have to wait for each other, while executions with different context values can run in parallel.; No; —; —; maxLength=4000, textCase=UPPER; `process[backgroundExecution.runInBackground] = true [explicit]`;
- `tempFileHandling` — `<STRING>`; To execute this chain in the background, &PRODUCT_NAME. clones the current APEX session\; and all background executions will work with the session clone. Determine how to deal with temporary files, uploaded through a File Browse page item.; Yes; `ignore`; `<enum:[ignore:"Ignore", move:"Move", copy:"Copy"]>`; maxLength=4000; `process[backgroundExecution.runInBackground] = true [explicit]`;
- `tempFileItems` — `<STRING>`; Specify a list of page items to move or copy to the session clone for this background execution. If nothing is selected, all temporary files are affected.; No; —; —; acceptsArray, maxLength=4000, textCase=UPPER; `process[backgroundExecution.runInBackground] = true [explicit]` and (`process[backgroundExecution.tempFileHandling] = move [explicit]` or `process[backgroundExecution.tempFileHandling] = copy [explicit]`);
- `executionsLimit` — `<NUMBER>`; If an execution limit is specified, &PRODUCT_NAME. will raise an error message, if an application user requests more than the specified limit of background executions within the current session. For instance, if a value of 3 is specified, end users see an error message when attempting to submit the fourth background execution. This is useful to prevent users from submitting large amounts of background executions to the server.; No; —; —; —; `process[backgroundExecution.runInBackground] = true [explicit]`;
- `submitImmediately` — `<BOOLEAN>`; Enable this switch if the background process should be submitted for execution immediately, outside of the current transaction. If the current transaction is rolled back, the submitted execution remains in the queue. When disabled, the background process submission will be part of the current transaction.; Yes; `false`; —; —; `process[backgroundExecution.runInBackground] = true [explicit]`;

### identification (direct group)

- `name` — `<STRING>`; Enter the name of the process for easy identification by developers.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[executionChain:"Execution Chain"]>`; —; —;
- `executionChain` — `<@process>`; —; No; —; —; lovType=COMPONENT; —;

### serialization

- `serialize` — `<BOOLEAN>`; Specify whether to serialize executions of this execution chain. When set to On, all executions (from all APEX sessions) with the same Context Value will be serialized, to avoid concurrent executions in the background. An execution with a NULL context value will block executions regardless of the context value, and a new execution with a NULL context value will only run, if no other execution of this process is running.  Use this setting when processes of this chain are likely to work on the same resources, for instance, performing DML on the same row in a table.; Yes; `false`; —; —; `process[backgroundExecution.runInBackground] = true [explicit]`;
- `whenAlreadyRunning` — `<STRING>`; Specify the behavior when a background execution is added, while another execution with the same or a NULL context value is already running.; Yes; `wait`; `<enum:[wait:"Wait", error:"Error"]>`; maxLength=4000; `process[backgroundExecution.runInBackground] = true [explicit]` and `process[serialization.serialize] = true [explicit]`;

### genAI

- `agent` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; `process[identification.type] satisfies: Configurable "AI Enabled"` and `process[genAI.enabled] = true` or `?`;
- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; `process[identification.type] satisfies: Configurable "AI Enabled"` and `process[genAI.enabled] = true` and `process[genAI.agent] is absent` or `?`;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `process[identification.type] satisfies: Configurable "AI System Prompt"` and `process[identification.type] satisfies: Configurable "AI Enabled"` and `process[genAI.enabled] = true` and `process[genAI.agent] is absent` or `?`;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `point` — `<STRING>`; —; Yes; `processing`; `<enum:[newSession:"New Session", beforeHeader:"Before Header", afterHeader:"After Header", beforeRegions:"Before Regions", afterRegions:"After Regions", beforeFooter:"Before Footer", afterFooter:"After Footer", afterSubmit:"After Submit", processing:"Processing", ajaxCallback:"Ajax Callback"]>`; —; `process[identification.executionChain] is absent`;
- `runProcess` — `<STRING>`; —; Yes; `oncePerPageVisitDefault`; `<enum:[oncePerSessionOrWhenReset:"Once Per Session or When Reset", oncePerPageVisitDefault:"Once Per Page Visit (default)"]>`; —; `process[identification.executionChain] is absent`;

### successMessage

- `successMessage` — `<STRING>`; Enter the success message for this process. If the process runs and does not generate an error, then this process success message displays in the notification section of the resulting page displayed. If you are branching to another page via a URL redirect, you may need to check the preserve success message attribute. For multi row processes, the following substitution string can be used to get the number of records processed:    Insert: #MRI_COUNT#   Update: #MRU_COUNT#   Delete: #MRD_COUNT#  For the Send E-Mail process type the substitution string #TO# can be used to get the addressees of the e-mail. Plug-ins can have other substitution strings as well. See Plug-in documentation for details.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### error

- `errorMessage` — `<STRING>`; Enter the error message for this process. This message displays if an unhandled exception is raised. After any error processing stops, a rollback is issued and an error message displays. Note: the SQL error message sqlerrm displays by default if On Error Page is defined as the error display location, there is no need to add #SQLERRM# to your error text. Error messages can include the following substitution strings:    #SQLERRM_TEXT#   Text of error message without the error number.   #SQLERRM#   Complete error message. ; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `displayLocation` — `<STRING>`; —; Yes; `inlineInNotification`; `<enum:[inlineInNotification:"Inline in Notification", onErrorPage:"On Error Page"]>`; —; `process[identification.executionChain] is absent` and (`process[execution.point] = afterSubmit [explicit]` or `process[execution.point] = processing [explicit]`);

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `executionMappingIdentifier` — `<STRING>`; —; No; —; —; numeric value, for import, use distinct values across page processes in the application, compiler: unique among process components within the same page, two omitted values collide; —;

### serverSideCondition

- `whenButtonPressed` — `<@button>`; —; No; —; —; lovType=COMPONENT; —;
- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `process[serverSideCondition.type] = rowsReturned` or `process[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `process[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `process[serverSideCondition.type] = expression` and `process[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `process[serverSideCondition.type] = expression` and `process[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `process[serverSideCondition.type] = expression` and `process[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `process[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `process[serverSideCondition.type] = functionBody` and `process[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `process[serverSideCondition.type] = functionBody` and `process[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `process[serverSideCondition.type] = request=Value` or `process[serverSideCondition.type] = request!=Value` or `process[serverSideCondition.type] = requestIsContainedInValue` or `process[serverSideCondition.type] = requestIsNotContainedInValue` or `process[serverSideCondition.type] = currentLanguageIsContainedInValue` or `process[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `process[serverSideCondition.type] = currentLanguage!=value` or `process[serverSideCondition.type] = currentLanguage=value` or `process[serverSideCondition.type] = cgiEnvDadName=value` or `process[serverSideCondition.type] = cgiEnvDadName!=value` or `process[serverSideCondition.type] = cgiEnvServerName=value` or `process[serverSideCondition.type] = cgiEnvServerName!=value` or `process[serverSideCondition.type] = cgiEnvHttpHost=value` or `process[serverSideCondition.type] = cgiEnvHttpHost!=value` or `process[serverSideCondition.type] = item=value` or `process[serverSideCondition.type] = item!=value` or `process[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `process[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `process[serverSideCondition.type] = textIsContainedInValue` or `process[serverSideCondition.type] = textIsNotContainedInValue` or `process[serverSideCondition.type] = text=value` or `process[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `process[serverSideCondition.type] = item=value` or `process[serverSideCondition.type] = item!=value` or `process[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `process[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `process[serverSideCondition.type] = itemIsNull` or `process[serverSideCondition.type] = itemIsNotNull` or `process[serverSideCondition.type] = itemIsZero` or `process[serverSideCondition.type] = itemIsNotZero` or `process[serverSideCondition.type] = itemIsNullOrZero` or `process[serverSideCondition.type] = itemIsNotNullAndNotZero` or `process[serverSideCondition.type] = itemContainsNoSpaces` or `process[serverSideCondition.type] = itemIsNumeric` or `process[serverSideCondition.type] = itemIsNotNumeric` or `process[serverSideCondition.type] = itemIsAlphanumeric` or `process[serverSideCondition.type] = itemIsInColonDelimitedList` or `process[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `process[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `process[serverSideCondition.type] = userPreference=value` or `process[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `process[serverSideCondition.type] = currentPage=page` or `process[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `process[serverSideCondition.type] = currentPageInList` or `process[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `process[serverSideCondition.type] = textIsContainedInItem` or `process[serverSideCondition.type] = textIsContainedInValue` or `process[serverSideCondition.type] = textIsNotContainedInValue` or `process[serverSideCondition.type] = text=value` or `process[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `process[serverSideCondition.type] = itemIsInColonDelimitedList` or `process[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### identification (direct group)

- `formRegion` — `<@region>`; —; Yes; —; —; lovType=COMPONENT; `process[identification.type] satisfies: Form`;
- `editableRegion` — `<@region>`; —; No; —; —; lovType=COMPONENT, requiredWhen=process[identification.type] requires feature REGION_REQUIRED; `process[identification.type] satisfies: Region`;

### genAI

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `process[identification.type] satisfies: Configurable "AI Enabled"`;

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL"]>`; —; ?;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `process[source.location] = localDatabase [explicit]`;
- `plsqlCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `process[source.location] = localDatabase [explicit]` and `process[source.language] = plsql [explicit]`;
- `javaScriptCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `process[source.location] = localDatabase [explicit]` and `process[source.language] = javaScript-mle [explicit]`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `process[source.location] = restEnabledSql [explicit]`;
- `plsqlCode` — `<STRING>`; Enter the PL/SQL code to be executed on the remote database.; Yes; —; —; multiline, fenceLanguage=plsql; `process[source.location] = restEnabledSql [explicit]`;

### serverSideCondition

- `executionScope` — `<STRING>`; —; Yes; `forCreatedAndModifiedRows`; `<enum:[forCreatedAndModifiedRows:"For Created and Modified Rows", allSubmittedRows:"All Submitted Rows"]>`; —; `process[identification.type] satisfies: Region` and `process[identification.editableRegion] is present`;
- `executeCondition` — `<STRING>`; —; Yes; `forEachRow`; `<enum:[forEachRow:"For Each Row", once:"Once"]>`; —; `process[identification.type] satisfies: Region` and `process[identification.editableRegion] is present` and `process[serverSideCondition.type] is present` and `process[serverSideCondition.type] != never`;
