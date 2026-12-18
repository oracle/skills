# plugin-variants/switch

- componentType: `activity`
- identifierRequired: true
- identifierProperty: `staticId`

## Required child components

Counts apply only when the stated condition is satisfied. Conditions refer to component metadata, not APEXLang properties to emit.

- [connection](../../connection-c2/connection-c2.md): minimum 1; when `activity[identification.type] = switch` or `activity[identification.type] = draftSwitch`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a name for the workflow activity.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[switch:"Switch"]>`; —; —;

### switch

- `type` — `<STRING>`; Select the type of switch.; Yes; `trueFalseCheck`; `<enum:[trueFalseCheck:"True False Check", checkWorkflowVar:"Check Workflow Variable", case:"Case", if:"If Elsif Else"]>`; maxLength=4000; —;

### compare

- `dataType` — `<STRING>`; The data type of the result of the CASE expression. The result of the CASE expression from the code editor is always expected to be a varchar2, and the data type is applied only at runtime when the case statement is being executed.; Yes; `varchar2`; `<enum:[varchar2:"VARCHAR2", number:"NUMBER", boolean:"BOOLEAN", timestamp:"TIMESTAMP", timestampWithTimeZone:"TIMESTAMP WITH TIME ZONE", timestampWithLocalTimeZone:"TIMESTAMP WITH LOCAL TIME ZONE"]>`; maxLength=4000; `activity[switch.type] = case [explicit]`;
- `compareType` — `<STRING>`; The type of the CASE condition.; Yes; `sqlQuery`; `<enum:[sqlQuery:"SQL Query", expression:"Expression", functionBody:"Function Body"]>`; maxLength=4000; `activity[switch.type] = case [explicit]`;
- `compareLanguage` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL&#x2F\;SQL", js-mle:"JAVASCRIPT (MLE)"]>`; —; `activity[switch.type] = case [explicit]` and (`activity[compare.compareType] = expression [explicit]` or `activity[compare.compareType] = functionBody [explicit]`);
- `compareVar` — `<STRING>`; The Workflow Variable used for the comparison.; Yes; —; —; maxLength=4000, textCase=UPPER; `activity[switch.type] = checkWorkflowVar [explicit]`;
- `compareSqlQuery` — `<STRING>`; SQL Query used to specify the condition in a Case Switch.; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activity[switch.type] = case [explicit]` and `activity[compare.compareType] = sqlQuery [explicit]`;
- `comparePlsqlExpression` — `<STRING>`; Expression used in a Case Switch.; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[switch.type] = case [explicit]` and `activity[compare.compareType] = expression [explicit]`;
- `comparePlsqlFunctionBody` — `<STRING>`; Function Body used to specify the condition in a Case switch.; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[switch.type] = case [explicit]` and `activity[compare.compareType] = functionBody [explicit]`;

### condition

- `conditionType` — `<STRING>`; The condition types in a True False Check Switch.; Yes; `rowsReturned`; `<enum:[rowsReturned:"Rows Returned", rowsNotReturned:"Rows Not Returned", expression:"Expression", functionBody:"Function Body", workflowVarEqualsValue:"Workflow Variable = Value", workflowVarNotEqualsValue:"Workflow Variable != Value", workflowVarIsNull:"Workflow Variable is NULL", workflowVarIsNotNull:"Workflow Variable is NOT NULL"]>`; maxLength=4000; `activity[switch.type] = trueFalseCheck [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL&#x2F\;SQL", js-mle:"JAVASCRIPT (MLE)"]>`; —; `activity[switch.type] = trueFalseCheck [explicit]` and (`activity[condition.conditionType] = expression [explicit]` or `activity[condition.conditionType] = functionBody [explicit]`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activity[switch.type] = trueFalseCheck [explicit]` and (`activity[condition.conditionType] = rowsReturned [explicit]` or `activity[condition.conditionType] = rowsNotReturned [explicit]`);
- `plsqlExpression` — `<STRING>`; SQL or PLSQL Expression that returns a Boolean Value in a True False Check switch.; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[switch.type] = trueFalseCheck [explicit]` and `activity[condition.conditionType] = expression [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; PLSQL Function Body that returns a Boolean Value in a True False Check switch.; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[switch.type] = trueFalseCheck [explicit]` and `activity[condition.conditionType] = functionBody [explicit]`;
- `workflowVar` — `<STRING>`; The Workflow Variable to be compared in Check Workflow Variable or True False Check switches.; Yes; —; —; maxLength=4000, textCase=UPPER; `activity[switch.type] = trueFalseCheck [explicit]` and (`activity[condition.conditionType] = workflowVarIsNull [explicit]` or `activity[condition.conditionType] = workflowVarIsNotNull [explicit]` or `activity[condition.conditionType] = workflowVarEqualsValue [explicit]` or `activity[condition.conditionType] = workflowVarNotEqualsValue [explicit]`);
- `value` — `<STRING>`; The Value to be compared against a Workflow Variable in True False Check or Check Workflow Variable switches. If the Workflow Variable has a format mask specified, it is expected that the compare value is also formatted according to the same mask.; Yes; —; —; maxLength=4000; `activity[switch.type] = trueFalseCheck [explicit]` and (`activity[condition.conditionType] = workflowVarEqualsValue [explicit]` or `activity[condition.conditionType] = workflowVarNotEqualsValue [explicit]`);

### genAI

- `agent` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` or `?`;
- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` and `activity[genAI.agent] is absent` or `?`;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `activity[identification.type] satisfies: Configurable "AI System Prompt"` and `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` and `activity[genAI.agent] is absent` or `?`;

### additionalData

- `sqlQuery` — `<STRING>`; Enter a SQL query to read additional data.                 The column names of the query can be used as bind variables and substitution                 strings to evaluate conditions or activity variables during the execution of the activity.                 The result of the query should contain only one row.                  If the query returns no result or more than one row then the activity fails during execution.; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; ?;

### deadline

- `dueOnType` — `<STRING>`; —; No; —; `<enum:[interval:"Interval", sqlQuery:"SQL Query", expression:"Expression", functionBody:"Function Body", schedulerExpression:"Scheduler Expression"]>`; —; ?;
- `interval` — `<STRING>`; —; Yes; —; —; maxLength=255; `activity[deadline.dueOnType] = interval`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activity[deadline.dueOnType] = sqlQuery`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `activity[deadline.dueOnType] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activity[deadline.dueOnType] = expression` and `activity[deadline.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[deadline.dueOnType] = expression` and `activity[deadline.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `activity[deadline.dueOnType] = expression` and `activity[deadline.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `activity[deadline.dueOnType] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[deadline.dueOnType] = functionBody` and `activity[deadline.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `activity[deadline.dueOnType] = functionBody` and `activity[deadline.language] = javaScript-mle [explicit]`;
- `schedulerExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=255; `activity[deadline.dueOnType] = schedulerExpression`;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### parallelFlow

- `branch` — `<@branch>`; —; No; —; —; lovType=COMPONENT; ?;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `label` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `diagram` — `<STRING>`; —; No; —; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### genAI

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `activity[identification.type] satisfies: Configurable "AI Enabled"`;

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL"]>`; —; ?;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `activity[source.location] = localDatabase [explicit]`;
- `plsqlCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `activity[source.location] = localDatabase [explicit]` and `activity[source.language] = plsql [explicit]`;
- `javaScriptCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `activity[source.location] = localDatabase [explicit]` and `activity[source.language] = javaScript-mle [explicit]`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `activity[source.location] = restEnabledSql [explicit]`;
- `plsqlCode` — `<STRING>`; Enter the PL/SQL code to be executed on the remote database.; Yes; —; —; multiline, fenceLanguage=plsql; `activity[source.location] = restEnabledSql [explicit]`;
