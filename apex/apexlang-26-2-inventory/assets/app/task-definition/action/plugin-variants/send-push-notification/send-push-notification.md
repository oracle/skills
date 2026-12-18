# plugin-variants/sendPushNotification

- componentType: `action`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a name for the task definition action.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[sendPushNotification:"Send Push Notification"]>`; —; —;

### settings

- `to` — `<STRING>`; Username of the application user who should receive the push notification. To receive the notification, the user must have subscribed to the application first. Username is case sensitive.; Yes; —; —; maxLength=255; —;
- `title` — `<STRING>`; Title of the push notification.; Yes; —; —; maxLength=4000; —;
- `body` — `<STRING>`; Body of the push notification.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `linkTarget` — `<COMPLEX>`; URL of the page that will be opened when the user clicks on the push notification. This works better when deep linking is enabled or rejoin session is enabled on the application. Defaults to the home page of the application.; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=275], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; —;

### execution

- `onEvent` — `<STRING>`; —; Yes; `claim`; `<enum:[claim:"Claim", complete:"Complete", setOutcome:"Set Outcome", delegate:"Delegate", updateComment:"Update Comment", updatePriority:"Update Priority", updateParameter:"Update Parameter", release:"Release", cancel:"Cancel", create:"Create", requestInformation:"Request Information", submitInformation:"Submit Information", beforeExpire:"Before Expire", expire:"Expire", fail:"Fail"]>`; —; —;
- `outcome` — `<STRING>`; —; No; —; `<enum:[approved:"Approved", rejected:"Rejected"]>`; —; `action[execution.onEvent] = complete [explicit]` and `taskDefinition[identification.type] = approval`;
- `outcome` — `<STRING>`; —; Yes; —; —; maxLength=255; `action[execution.onEvent] = setOutcome [explicit]`;
- `beforeExpirationInterval` — `<STRING>`; —; No; —; —; —; `action[execution.onEvent] = beforeExpire [explicit]`;
- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### successMessage

- `successMessage` — `<STRING>`; Enter the success message for this process. If the process runs and does not generate an error, then this process success message displays in the notification section of the resulting page displayed. If you are branching to another page via a URL redirect, you may need to check the preserve success message attribute. For multi row processes, the following substitution string can be used to get the number of records processed:    Insert: #MRI_COUNT#   Update: #MRU_COUNT#   Delete: #MRD_COUNT#  For the Send E-Mail process type the substitution string #TO# can be used to get the addressees of the e-mail. Plug-ins can have other substitution strings as well. See Plug-in documentation for details.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### error

- `errorMessage` — `<STRING>`; Enter an error message to be written to the task history when the processing fails. Use #SQLERRM# as a placeholder for the actual ORA error message.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `logging` — `<STRING>`; —; Yes; `none`; `<enum:[none:"None", success:"Success", failure:"Failure", all:"All"]>`; —; —;
- `stopExecutionOnError` — `<BOOLEAN>`; Enable when processing for the current task should stop on error. Subsequent actions will not be processed in this case and the task will go the ERRORED state.; Yes; `true`; —; —; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[rowsReturned:"Rows returned", noRowsReturned:"No Rows returned", expression:"Expression", functionBody:"Function Body", item=value:"Item = Value", item!=value:"Item != Value", itemIsNull:"Item is NULL", itemIsNotNull:"Item is NOT NULL", itemIsZero:"Item is zero", itemIsNotZero:"Item is NOT zero", itemIsNullOrZero:"Item is NULL or zero", itemIsNotNullAndNotZero:"Item is NOT NULL and NOT zero", itemContainsNoSpaces:"Item contains no spaces", itemIsNumeric:"Item is numeric", itemIsNotNumeric:"Item is NOT numeric", itemIsAlphanumeric:"Item is alphanumeric", itemIsInColonDelimitedList:"Item is in colon delimited list", itemIsNotInColonDelimitedList:"Item is NOT in colon delimited list", textIsContainedInItem:"Text is contained in Item", text=value:"Text = Value", text!=value:"Text != Value", textIsContainedInValue:"Text is contained in Value", textIsNotContainedInValue:"Text is NOT contained in Value", never:"Never"]>`; deprecatedValues=textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `action[serverSideCondition.type] = rowsReturned` or `action[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `action[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `action[serverSideCondition.type] = expression` and `action[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `action[serverSideCondition.type] = expression` and `action[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `action[serverSideCondition.type] = expression` and `action[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `action[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `action[serverSideCondition.type] = functionBody` and `action[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `action[serverSideCondition.type] = functionBody` and `action[serverSideCondition.language] = javaScript-mle [explicit]`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `action[serverSideCondition.type] = item=value` or `action[serverSideCondition.type] = item!=value` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `action[serverSideCondition.type] = itemIsNull` or `action[serverSideCondition.type] = itemIsNotNull` or `action[serverSideCondition.type] = itemIsZero` or `action[serverSideCondition.type] = itemIsNotZero` or `action[serverSideCondition.type] = itemIsNullOrZero` or `action[serverSideCondition.type] = itemIsNotNullAndNotZero` or `action[serverSideCondition.type] = itemContainsNoSpaces` or `action[serverSideCondition.type] = itemIsNumeric` or `action[serverSideCondition.type] = itemIsNotNumeric` or `action[serverSideCondition.type] = itemIsAlphanumeric` or `action[serverSideCondition.type] = itemIsInColonDelimitedList` or `action[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `action[serverSideCondition.type] = textIsContainedInItem`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `action[serverSideCondition.type] = textIsContainedInItem` or `action[serverSideCondition.type] = textIsContainedInValue` or `action[serverSideCondition.type] = textIsNotContainedInValue` or `action[serverSideCondition.type] = text=value` or `action[serverSideCondition.type] = text!=value`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `action[serverSideCondition.type] = item=value` or `action[serverSideCondition.type] = item!=value` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `action[serverSideCondition.type] = textIsContainedInValue` or `action[serverSideCondition.type] = textIsNotContainedInValue` or `action[serverSideCondition.type] = text=value` or `action[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `action[serverSideCondition.type] = itemIsInColonDelimitedList` or `action[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL"]>`; —; ?;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `action[source.location] = localDatabase [explicit]`;
- `plsqlCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `action[source.location] = localDatabase [explicit]` and `action[source.language] = plsql [explicit]`;
- `javaScriptCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `action[source.location] = localDatabase [explicit]` and `action[source.language] = javaScript-mle [explicit]`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `action[source.location] = restEnabledSql [explicit]`;
- `plsqlCode` — `<STRING>`; Enter the PL/SQL code to be executed on the remote database.; Yes; —; —; multiline, fenceLanguage=plsql; `action[source.location] = restEnabledSql [explicit]`;
