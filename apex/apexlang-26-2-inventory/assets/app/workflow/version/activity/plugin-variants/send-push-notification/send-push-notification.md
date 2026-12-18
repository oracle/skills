# plugin-variants/sendPushNotification

- componentType: `activity`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a name for the workflow activity.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[sendPushNotification:"Send Push Notification"]>`; —; —;

### settings

- `to` — `<STRING>`; Username of the application user who should receive the push notification. To receive the notification, the user must have subscribed to the application first. Username is case sensitive.; Yes; —; —; maxLength=255; —;
- `title` — `<STRING>`; Title of the push notification.; Yes; —; —; maxLength=4000; —;
- `body` — `<STRING>`; Body of the push notification.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `linkTarget` — `<COMPLEX>`; URL of the page that will be opened when the user clicks on the push notification. This works better when deep linking is enabled or rejoin session is enabled on the application. Defaults to the home page of the application.; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=275], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; —;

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
