# taskDefinition

- componentType: `taskDefinition`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/task-definitions/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Name of this task definition.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[approval:"Approval Task", action:"Action Task"]>`; —; —;

### task

- `subject` — `<STRING>`; —; Yes; —; —; maxLength=400; —;
- `priority` — `<STRING>`; —; Yes; `3`; `<enum:[1:"1-Urgent", 2:"2-High", 3:"3-Medium", 4:"4-Low", 5:"5-Lowest"]>`; —; —;
- `initiatorCanComplete` — `<BOOLEAN>`; —; Yes; `false`; —; —; `taskDefinition[identification.type] = approval`;
- `outcomes` — `<STRING>`; —; No; —; —; maxLength=4000; `taskDefinition[identification.type] = action`;

### deadline

- `dueOnType` — `<STRING>`; —; No; —; `<enum:[interval:"Interval", sqlQuery:"SQL Query", expression:"Expression", functionBody:"Function Body", schedulerExpression:"Scheduler Expression"]>`; —; —;
- `interval` — `<STRING>`; —; Yes; —; —; maxLength=255; `taskDefinition[deadline.dueOnType] = interval`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `taskDefinition[deadline.dueOnType] = sqlQuery`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `taskDefinition[deadline.dueOnType] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `taskDefinition[deadline.dueOnType] = expression` and `taskDefinition[deadline.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `taskDefinition[deadline.dueOnType] = expression` and `taskDefinition[deadline.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `taskDefinition[deadline.dueOnType] = expression` and `taskDefinition[deadline.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `taskDefinition[deadline.dueOnType] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `taskDefinition[deadline.dueOnType] = functionBody` and `taskDefinition[deadline.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `taskDefinition[deadline.dueOnType] = functionBody` and `taskDefinition[deadline.language] = javaScript-mle [explicit]`;
- `schedulerExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=255; `taskDefinition[deadline.dueOnType] = schedulerExpression`;
- `expirationPolicy` — `<STRING>`; —; Yes; `none`; `<enum:[none:"None", expire:"Expire", renew:"Renew"]>`; —; `taskDefinition[deadline.dueOnType] is present`;
- `maxRenewalCount` — `<NUMBER>`; —; Yes; —; —; —; `taskDefinition[deadline.dueOnType] is present` and `taskDefinition[deadline.expirationPolicy] = renew [explicit]`;

### source

- `type` — `<STRING>`; —; Yes; `none`; `<enum:[none:"None", tableView:"Table / View", sqlQuery:"SQL Query"]>`; —; —;
- `tableOwner` — `<STRING>`; —; No; —; —; —; `taskDefinition[source.type] = tableView [explicit]`;
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; `taskDefinition[source.type] = tableView [explicit]`;
- `sqlQuery` — `<STRING>`; A SQL Query returning the system of records Specify the SQL query that will be the source of the data evaluated during the execution of the task associated with this task definition, for example:  select empno, ename, job, sal from  emp  Column values can be used within task definition actions with bind variable syntax (for example, :EMPNO).; Yes; —; —; multiline, fenceLanguage=sql; `taskDefinition[source.type] = sqlQuery [explicit]`;

### columnMapping

- `primaryKeyColumn` — `<STRING>`; The primary key column for the table which will serve as the system of records for actions defined for this task definition.; No; —; —; —; `taskDefinition[source.type] = tableView [explicit]`;

### advanced

- `staticId` — `<STRING>`; Static ID for this task definition. The static ID is used when manually executing the automation with the APEX_APPROVAL package (APEX_HUMAN_TASK.CREATE_TASK).; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `vacationRuleProcedureName` — `<STRING>`; —; No; —; —; maxLength=500; —;
- `detailsPage` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=275], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
