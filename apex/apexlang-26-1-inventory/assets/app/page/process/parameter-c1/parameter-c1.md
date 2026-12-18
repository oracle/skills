# parameter

- componentType: `parameter`
- identifierRequired: false
- appliesWhen: `process[identification.type] = workflow`

## Properties

### identification (direct group)

- `name` — `<@parameter>`; —; Yes; —; —; lovType=COMPONENT; —;

### value

- `type` — `<STRING>`; —; Yes; `item`; `<enum:[staticValue:"Static Value", item:"Item", sqlQuery:"SQL Query (return single value)", expression:"Expression", functionBody:"Function Body", preference:"Preference", default:"Default", null:"Null"]>`; —; ?;
- `staticValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `parameter[value.type] = staticValue [explicit]`;
- `staticValue` — `<STRING>`; —; Yes; —; `<enum:[true:"True", false:"False"]>`; —; `parameter[value.type] = staticValue [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `parameter[value.type] = sqlQuery [explicit]`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `parameter[value.type] = item [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `parameter[value.type] = expression [explicit]`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `parameter[value.type] = expression [explicit]` and `parameter[value.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `parameter[value.type] = expression [explicit]` and `parameter[value.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `parameter[value.type] = expression [explicit]` and `parameter[value.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `parameter[value.type] = functionBody [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `parameter[value.type] = functionBody [explicit]` and `parameter[value.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `parameter[value.type] = functionBody [explicit]` and `parameter[value.language] = javaScript-mle [explicit]`;
- `formatMask` — `<STRING>`; Format mask to convert the Static or Item value to the data type of the workflow parameter.; No; —; —; maxLength=255; `parameter[value.type] = staticValue [explicit]` or `parameter[value.type] = item [explicit]`;
- `trueValue` — `<STRING>`; —; No; —; —; maxLength=10; `parameter[value.type] = item [explicit]` or `parameter[value.type] = preference [explicit]`;
- `falseValue` — `<STRING>`; —; No; —; —; maxLength=10; `parameter[value.type] = item [explicit]` or `parameter[value.type] = preference [explicit]`;
