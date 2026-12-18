# participant

- componentType: `participant`
- identifierRequired: false

## Properties

### identification (direct group)

- `type` — `<STRING>`; —; Yes; `potentialOwner`; `<enum:[potentialOwner:"Potential Owner", businessAdministrator:"Business Administrator", excludedOwner:"Excluded Owner", excludedAdmin:"Excluded Admin"]>`; —; —;
- `identityType` — `<STRING>`; —; Yes; `user`; `<enum:[user:"User", authorizationScheme:"Authorization Scheme"]>`; —; —;

### value

- `type` — `<STRING>`; —; Yes; `staticValue`; `<enum:[staticValue:"Static Value", sqlQuery:"SQL Query", expression:"Expression", functionBody:"Function Body"]>`; —; —;
- `staticValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `participant[value.type] = staticValue [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `participant[value.type] = sqlQuery [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `participant[value.type] = expression [explicit]`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `participant[value.type] = expression [explicit]` and `participant[value.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `participant[value.type] = expression [explicit]` and `participant[value.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `participant[value.type] = expression [explicit]` and `participant[value.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `participant[value.type] = functionBody [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `participant[value.type] = functionBody [explicit]` and `participant[value.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `participant[value.type] = functionBody [explicit]` and `participant[value.language] = javaScript-mle [explicit]`;
