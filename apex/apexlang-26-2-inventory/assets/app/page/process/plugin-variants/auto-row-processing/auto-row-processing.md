# plugin-variants/autoRowProcessing

- componentType: `process`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name of the process for easy identification by developers.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[autoRowProcessing:"Automatic Row Processing (DML)"]>`; —; —;
- `executionChain` — `<@process>`; —; No; —; —; lovType=COMPONENT; —;

### target

- `tableOwner` — `<STRING>`; Select the table owner (schema) name.; No; —; —; maxLength=128; —;
- `tableName` — `<STRING>`; Enter the case-sensitive table or view name. You can type in the name or pick from the list.; Yes; —; —; maxLength=128; —;
- `pkColumn` — `<STRING>`; Select the column containing the primary key value. For tables with more than two-part primary keys, select ROWID.; Yes; —; —; maxLength=128; —;
- `pkItem` — `<STRING>`; Enter the page or application item that holds the primary key column value. You can type in the name or pick from the list.; Yes; —; —; maxLength=4000, textCase=UPPER; —;
- `secondaryKeyColumn` — `<STRING>`; Select the column containing the second primary key value. This attribute should only be populated if your primary key is composed of two columns.; No; —; —; maxLength=128; `process[target.pkColumn] != ROWID`;
- `secondaryKeyItem` — `<STRING>`; Enter the page or application item that holds the secondary key column value. You can type in the name or pick from the list.; Yes; —; —; maxLength=4000, textCase=UPPER; `process[target.pkColumn] != ROWID` and `process[target.secondaryKeyColumn] is present`;
- `rowVersionColumn` — `<STRING>`; Select the column that identifies the version of the row, this column does not need to be present on the page. Leave this attribute blank to use the built-in checksum. Opportunistic locking uses lost update detection to ensure data integrity in applications where data can be accessed concurrently. &PRODUCT_NAME. can use a built in checksum to perform lost update detection and determine the version of the row. The checksum is a hash function of all the column values for the specific table row. It is retrieved when the record is queried from the database in Automatic Row Fetch, and then compared against the hash of the current record in the database as part of this process. If the two values are the same then the update proceeds, otherwise an error is raised by this process. This attribute enables you to specify a single column which holds the row version, as an alternative to using the built-in checksum processing. This column should be updated whenever a record in the database is updated. Oracle recommends implementing a Before Update database trigger on the table to increment or otherwise update the row version column. NUMBER columns are presumed to contain a sequence number for the row. However, DATE and TIMESTAMP columns can also be used. The advantage of using a single column is that the &PRODUCT_NAME. engine does not need to perform the hash of the complete row, instead it can just compare a single column value.; No; —; —; maxLength=128; —;
- `runtimeWhereClause` — `<STRING>`; Enter the SQL WHERE clause to append to all generated INSERT, UPDATE, and DELETE statements. Use this attribute to limit the records used within automatically generated SQL calls.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `returnKeyIntoItem` — `<STRING>`; Enter the page or application item item to hold the primary key column value returned from a SQL INSERT statement. You can type in the name or pick from the list of available items. Specify this column to get back the primary key fields populated by sequences or database triggers. This value is set into session state by the process. ; No; —; —; maxLength=4000, textCase=UPPER; —;
- `returnSecondKeyIntoItem` — `<STRING>`; Enter the page or application item to hold the second primary key column value returned from a SQL INSERT statement. You can type in the name or pick from the list of available items.; No; —; —; maxLength=4000, textCase=UPPER; `process[target.pkColumn] != ROWID` and `process[target.secondaryKeyColumn] is present`;
- `lockRow` — `<BOOLEAN>`; Select whether each row to be updated or deleted is locked in the underlying table before processing the row.; Yes; `true`; —; —; —;
- `supportedOperations` — `<STRING>`; Check which data manipulation language (DML) operations are supported. This data manipulation process will perform DML when the request value is one of the listed values. When using a button to submit this page, the request value is set by the button.; Yes; —; `<enum:[insert:"Insert", update:"Update", delete:"Delete"]>`; acceptsArray, maxLength=4000, metadataDefault=I:U:D; —;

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
