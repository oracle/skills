# plugin-variants/humanTaskManage

- componentType: `process`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### action

- `type` — `<STRING>`; The type of operation to be performed on the task. Options are Approve, Reject, Complete, Set Outcome, Claim, Release, Delegate, Forward, Cancel, Comment and Invite Participant.  Approve and Reject can only be used with Approval Tasks.  Complete and Set Outcome are only used for Action Tasks.; Yes; `approve`; `<enum:[approve:"Approve", reject:"Reject", complete:"Complete", setOutcome:"Set Outcome", comment:"Comment", claim:"Claim", delegate:"Delegate", release:"Release", cancel:"Cancel", inviteParticipant:"Invite Participant", setPriority:"Set Priority", requestInfo:"Request Information", submitInfo:"Submit Information", setDueDate:"Set Due Date", renew:"Renew", removeParticipant:"Remove Participant", updateParam:"Update Parameter", excludeParticipant:"Exclude Participant"]>`; maxLength=4000; —;

### identification (direct group)

- `name` — `<STRING>`; Enter the name of the process for easy identification by developers.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[humanTaskManage:"Human Task - Manage"]>`; —; —;
- `executionChain` — `<@process>`; —; No; —; —; lovType=COMPONENT; —;

### humanTask

- `taskIdItem` — `<STRING>`; The Task Id identifies a task instance uniquely. This needs to be passed in as an attribute in order to Claim, Delegate, Cancel, Release, Forward, Approve, Reject, Complete, Invite Participants or Add Comments to a Task.; Yes; —; —; maxLength=4000, textCase=UPPER; —;
- `toUserItem` — `<STRING>`; A page item containing the new owner of a task.For the Delegate operation type, this indicates the user to which this task is being delegated by the current assignee of the task.   For the Invite Participant operation type, this indicates the user being added as a potential owner by the business administrator of the task.  This user should not be the same as the current user to whom the task is assigned.; Yes; —; —; maxLength=4000, textCase=UPPER; `process[action.type] = delegate [explicit]` or `process[action.type] = inviteParticipant [explicit]` or `process[action.type] = removeParticipant [explicit]` or `process[action.type] = excludeParticipant [explicit]`;
- `requestFromUserItem` — `<STRING>`; For the Request Information operation type, this optional attribute indicates requesting more information from a user other than the task initiator.; No; —; —; maxLength=4000, textCase=UPPER; `process[action.type] = requestInfo [explicit]`;
- `commentText` — `<STRING>`; This contains the comment added to the task either by the assignee, the initiator or the business administrator of the task. Substitution strings can be used in the comment text in the format &SAMPLE_TEXT.; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `process[action.type] = comment [explicit]` or `process[action.type] = requestInfo [explicit]` or `process[action.type] = submitInfo [explicit]`;
- `priorityItem` — `<STRING>`; A page item containing the priority of the task. It can be a value between 1 and 5. 1-Urgent, 2-High, 3-Medium, 4-Low and 5-Lowest.; Yes; —; —; maxLength=4000, textCase=UPPER; `process[action.type] = setPriority [explicit]`;
- `dueDateItem` — `<STRING>`; Page Item representing the due date to be set for a task. This will override any due date that was previously set for the task based on its task definition.; Yes; —; —; maxLength=4000, textCase=UPPER; `process[action.type] = setDueDate [explicit]`;
- `paramItem` — `<STRING>`; Item containing the Static ID of the parameter to be updated. The Updatable switch must be enabled for the parameter, otherwise an error will be raised.; Yes; —; —; maxLength=4000, textCase=UPPER; `process[action.type] = updateParam [explicit]`;
- `newValueItem` — `<STRING>`; Item containing the new value for the task parameter.; Yes; —; —; maxLength=4000, textCase=UPPER; `process[action.type] = updateParam [explicit]`;
- `outcomeItem` — `<STRING>`; Item containing the outcome to set for an Action Task.; Yes; —; —; maxLength=4000, textCase=UPPER; `process[action.type] = setOutcome [explicit]`;

### genAI

- `agent` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; `process[identification.type] satisfies: Configurable "AI Enabled"` and `process[genAI.enabled] = true` or `?`;
- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; `process[identification.type] satisfies: Configurable "AI Enabled"` and `process[genAI.enabled] = true` and `process[genAI.agent] is absent` or `?`;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `process[identification.type] satisfies: Configurable "AI System Prompt"` and `process[identification.type] satisfies: Configurable "AI Enabled"` and `process[genAI.enabled] = true` and `process[genAI.agent] is absent` or `?`;

### renew

- `renewedDueDateItem` — `<STRING>`; An (optional) page item, containing the Due Date for the renewed task. If not provided, the due date for the renewed task will be calculated based on the due on settings at the task definition level.; No; —; —; maxLength=4000, textCase=UPPER; `process[action.type] = renew [explicit]`;
- `renewedPriorityItem` — `<STRING>`; An (optional) page item, containing the Priority of the renewed task.  If not provided, the priority of the renewed task will be based on the priority defined at the task definition level. Possible Values are:  1 Urgent 2 High 3 Medium (default) 4 Low 5 Lowest ; No; —; —; maxLength=4000, textCase=UPPER; `process[action.type] = renew [explicit]`;
- `renewedTaskIdItem` — `<STRING>`; Page Item to store the ID of the renewed task.; No; —; —; maxLength=4000, textCase=UPPER; `process[action.type] = renew [explicit]`;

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
