# plugin-variants/generateTextWithAi

- componentType: `activity`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a name for the workflow activity.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[generateTextWithAi:"Generate Text With AI"]>`; —; —;

### inputValue

- `type` — `<STRING>`; Select the type of user input to be delivered to the AI service.; Yes; `item`; `<enum:[item:"Item", functionBody:"Function Body", expression:"Expression", sqlQuery:"SQL Query", onlySystemPrompt:"Only System Prompt"]>`; maxLength=4000; —;
- `item` — `<STRING>`; Enter the item used to set the user input. You can type in the name or pick from the list of available items.; Yes; —; —; maxLength=4000, textCase=UPPER; `activity[inputValue.type] = item [explicit]`;
- `language` — `<STRING>`; Select a language that is used to evaluate the entered expression.; Yes; `plsql`; `<enum:[plsql:"PL&#x2F\;SQL", js-mle:"JAVASCRIPT (MLE)"]>`; —; `activity[inputValue.type] = expression [explicit]`;
- `language` — `<STRING>`; Select a language that is used to execute the entered function body.; Yes; `plsql`; `<enum:[plsql:"PL&#x2F\;SQL", js-mle:"JAVASCRIPT (MLE)"]>`; —; `activity[inputValue.type] = functionBody [explicit]`;
- `plsqlExpression` — `<STRING>`; Enter a PL/SQL expression that returns a VARCHAR2 or CLOB which will be used as the input to the AI service.; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[inputValue.type] = expression [explicit]` and `activity[inputValue.language] = plsql [explicit]`;
- `jsExpression` — `<STRING>`; Enter a JavaScript expression that returns a string value which will be used as the input to the AI service.; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `activity[inputValue.type] = expression [explicit]` and `activity[inputValue.language] = js-mle [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; Enter a PL/SQL function body that returns a VARCHAR2 or CLOB which will be used as the input to the AI service.; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[inputValue.type] = functionBody [explicit]` and `activity[inputValue.language] = plsql [explicit]`;
- `jsFunctionBody` — `<STRING>`; Enter a JavaScript function body that returns a string value which will be used as the input to the AI service.; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `activity[inputValue.type] = functionBody [explicit]` and `activity[inputValue.language] = js-mle [explicit]`;
- `sqlQuery` — `<STRING>`; Specify the SQL query that generates the CSV output as input for the AI service. Note: The number of rows included in the output will be limited to the maximum specified by the Maximum Tokens attribute, with an absolute limit of 10000 rows.; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activity[inputValue.type] = sqlQuery [explicit]`;
- `maxTokens` — `<INTEGER>`; Specify the maximum number of tokens that the query result can include. If a row exceeds the remaining token limit, it will be entirely skipped to ensure the response stays within the specified token count. Note: The token calculation is only an approximate estimate of the exact calculation used by the AI service.; No; —; —; —; `activity[inputValue.type] = sqlQuery [explicit]`;

### genAI

- `agent` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` or `?`;
- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` and `activity[genAI.agent] is absent` or `?`;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `activity[identification.type] = generateTextWithAi` and `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` and `activity[genAI.agent] is absent` or `?`;

### useResponse

- `item` — `<STRING>`; Enter the item used as the destination for the response value that the AI service returns. You can type in the name or pick from the list of available items.; Yes; —; —; maxLength=4000, textCase=UPPER; —;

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
