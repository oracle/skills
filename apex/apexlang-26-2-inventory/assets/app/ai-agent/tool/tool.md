# tool

- componentType: `tool`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=64, textCase=LOWER, metadataValidation=`{"regExp":"^[abcdefghijklmnopqrstuvwxyz][_abcdefghijklmnopqrstuvwxyz1234567890]*$","error":{"en":"The tool name must only contain letters, numbers and underscores, and must start with a letter, for example \"send_invoice\"."}}`; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[executeClientsideCode:"Execute Client-side Code", executeClientsideCode:"Execute Client-side Code", executeServersideCode:"Execute Server-side Code", executeServersideCode:"Execute Server-side Code", retrieveData:"Retrieve Data", retrieveData:"Retrieve Data"]>`; —; —;
- `executionPoint` — `<STRING>`; —; Yes; —; `<enum:[augmentSystemPrompt:"Augment System Prompt", onDemand:"On Demand"]>`; —; —;
- `description` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `tool[identification.executionPoint] = onDemand`;

### userApproval

- `requiresConfirmation` — `<BOOLEAN>`; —; Yes; `false`; —; —; `tool[identification.executionPoint] = onDemand`;
- `title` — `<STRING>`; —; No; —; —; maxLength=255; `tool[identification.executionPoint] = onDemand` and `tool[userApproval.requiresConfirmation] = true [explicit]`;
- `message` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `tool[identification.executionPoint] = onDemand` and `tool[userApproval.requiresConfirmation] = true [explicit]`;
- `confirmLabel` — `<STRING>`; —; No; —; —; maxLength=255; `tool[identification.executionPoint] = onDemand` and `tool[userApproval.requiresConfirmation] = true [explicit]`;
- `cancelLabel` — `<STRING>`; —; No; —; —; maxLength=255; `tool[identification.executionPoint] = onDemand` and `tool[userApproval.requiresConfirmation] = true [explicit]`;

### notification

- `message` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `tool[identification.executionPoint] = onDemand`;
- `type` — `<STRING>`; —; No; —; `<enum:[info:"Info", success:"Success"]>`; —; `tool[identification.executionPoint] = onDemand` and `tool[notification.message] is present`;

### advanced

- `staticId` — `<STRING>`; Enter a unique Static ID to identify this component in API calls or refer to it in application export files. If you change the Static ID, dependent components will retain their references, but any existing API calls using the old ID must be updated manually.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### serverSideCondition

- `type` — `<STRING>`; Select a condition type that must be met in order for the Augment System Prompt tool to be executed, or the On Demand tool to be made available to the AI Service. For the condition types Any User Prompt contains and Last User Prompt contains, provide a comma-separated list of words to check for their presence in the user's prompt. In programmatic contexts, you can use the following special bind variables to access and evaluate the user's prompt: APEX$AI_LAST_USER_PROMPT: Contains the most recent user-entered prompt. APEX$AI_ALL_USER_PROMPTS: Contains all user prompts, concatenated into a single string.; No; —; `<enum:[anyUserPromptContains:"Any User Prompt contains", lastUserPromptContains:"Last User Prompt contains", rowsReturned:"Rows returned", noRowsReturned:"No Rows returned", expression:"Expression", functionBody:"Function Body", never:"Never"]>`; —; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `tool[serverSideCondition.type] = rowsReturned` or `tool[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `tool[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `tool[serverSideCondition.type] = expression` and `tool[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `tool[serverSideCondition.type] = expression` and `tool[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `tool[serverSideCondition.type] = expression` and `tool[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `tool[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `tool[serverSideCondition.type] = functionBody` and `tool[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `tool[serverSideCondition.type] = functionBody` and `tool[serverSideCondition.language] = javaScript-mle [explicit]`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `tool[serverSideCondition.type] = anyUserPromptContains` or `tool[serverSideCondition.type] = lastUserPromptContains`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
