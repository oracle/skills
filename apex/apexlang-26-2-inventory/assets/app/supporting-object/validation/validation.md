# validation

- componentType: `validation`
- identifierRequired: true
- identifierProperty: `name`
- filePath: `supporting-objects/validations.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name for the validation. This name should be descriptive so that developers can easily identify conditions being checked.; Yes; —; —; declarationIdentifier, maxLength=255; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### validation

- `type` — `<STRING>`; —; No; —; `<enum:[always:"Always", rowsReturned:"Rows returned", noRowsReturned:"No Rows returned", expression:"Expression", functionBody:"Function Body", never:"Never"]>`; deprecatedValues=always; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `validation[validation.type] = rowsReturned` or `validation[validation.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `validation[validation.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `validation[validation.type] = expression` and `validation[validation.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `validation[validation.type] = expression` and `validation[validation.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `validation[validation.type] = expression` and `validation[validation.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `validation[validation.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `validation[validation.type] = functionBody` and `validation[validation.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `validation[validation.type] = functionBody` and `validation[validation.language] = javaScript-mle [explicit]`;

### error

- `errorMessage` — `<STRING>`; Enter a message to be displayed when the conditions of this validation are not met.; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always:"Always", rowsReturned:"Rows returned", noRowsReturned:"No Rows returned", expression:"Expression", functionBody:"Function Body", never:"Never"]>`; deprecatedValues=always; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `validation[serverSideCondition.type] = rowsReturned` or `validation[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `validation[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `validation[serverSideCondition.type] = expression` and `validation[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `validation[serverSideCondition.type] = expression` and `validation[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `validation[serverSideCondition.type] = expression` and `validation[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `validation[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `validation[serverSideCondition.type] = functionBody` and `validation[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `validation[serverSideCondition.type] = functionBody` and `validation[serverSideCondition.language] = javaScript-mle [explicit]`;
