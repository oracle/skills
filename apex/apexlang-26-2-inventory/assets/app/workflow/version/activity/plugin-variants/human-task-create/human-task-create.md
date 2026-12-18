# plugin-variants/humanTaskCreate

- componentType: `activity`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### humanTask

- `definition` — `<@taskDefinition>`; The Task Definition contains the settings of a human task. It includes the Task Subject, Priority, Due Date, Participants, Parameters and Actions defined for a Human Task. The Subject and Priority attributes can be overridden when creating an instance of human task based on the task definition.; Yes; —; —; lovType=COMPONENT; —;
- `taskIdItem` — `<STRING>`; The page item where the ID of the newly created task instance can be stored.; No; —; —; maxLength=4000, textCase=UPPER; —;
- `detailsPkItem` — `<STRING>`; The page item pointing to the Primary Key of the system of records for which this task is defined.; No; —; —; maxLength=4000, textCase=UPPER; —;

### identification (direct group)

- `name` — `<STRING>`; Enter a name for the workflow activity.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[humanTaskCreate:"Human Task - Create"]>`; —; —;

### overrides

- `subject` — `<STRING>`; The Task Subject which summarizes the purpose of the task. This field can be used to override the subject of the task specified at the task definition level.; No; —; —; maxLength=4000; —;
- `priority` — `<NUMBER>`; The priority of the task. 1 - Urgent - 2 - High, 3 -Medium (also the default) and 4 -Low and 5 - Lowest Priority. This field, when provided, overrides the priority defined at the task definition level.; No; —; —; —; —;
- `initiatorCanComplete` — `<STRING>`; Specify if an initiator can approve or reject the task.Choose on to allow task initiators to approve or reject the task.Choose off to prohibit the initiator from completing the task.; No; —; `<enum:[true:"Yes", false:"No"]>`; maxLength=4000; —;

### settings

- `initiatorItem` — `<STRING>`; The ID of the user initiating the task. When not specified, this value defaults to the current logged in user.; No; —; —; maxLength=4000, textCase=UPPER; —;

### genAI

- `agent` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` or `?`;
- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` and `activity[genAI.agent] is absent` or `?`;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `activity[identification.type] satisfies: Configurable "AI System Prompt"` and `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` and `activity[genAI.agent] is absent` or `?`;

### result

- `outcome` — `<STRING>`; An (optional) attribute to store the Workflow Variable item to which the outcome of this task will be saved when the task is Approved or Rejected. This is applicable only when the task is being used as a Workflow Activity.; No; —; —; maxLength=4000, textCase=UPPER; —;
- `owner` — `<STRING>`; An (optional) attribute to store the Workflow Variable item to which the actual owner of this task will be saved when the task is Completed. This is applicable only when the task is being used as a Workflow Activity.; No; —; —; maxLength=4000, textCase=UPPER; —;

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
