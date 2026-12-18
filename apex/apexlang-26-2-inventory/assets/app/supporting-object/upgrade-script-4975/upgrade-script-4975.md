# upgradeScript

- componentType: `upgradeScript`
- identifierRequired: true
- identifierProperty: `name`
- filePath: `supporting-objects/upgrade-scripts.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; The name of this installation script.; Yes; —; —; declarationIdentifier, maxLength=255; —;

### execution

- `sequence` — `<NUMBER>`; The sequence number of this installation script. Scripts run in order of ascending sequence number.; Yes; —; —; —; —;

### script

- `type` — `<STRING>`; —; No; —; `<enum:[packageSpec:"Package Spec", packageBody:"Package Body", table:"Table"]>`; —; —;
- `content` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always:"Always", rowsReturned:"Rows returned", noRowsReturned:"No Rows returned", expression:"Expression", functionBody:"Function Body", never:"Never"]>`; deprecatedValues=always; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `upgradeScript[serverSideCondition.type] = rowsReturned` or `upgradeScript[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `upgradeScript[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `upgradeScript[serverSideCondition.type] = expression` and `upgradeScript[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `upgradeScript[serverSideCondition.type] = expression` and `upgradeScript[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `upgradeScript[serverSideCondition.type] = expression` and `upgradeScript[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `upgradeScript[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `upgradeScript[serverSideCondition.type] = functionBody` and `upgradeScript[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `upgradeScript[serverSideCondition.type] = functionBody` and `upgradeScript[serverSideCondition.language] = javaScript-mle [explicit]`;
