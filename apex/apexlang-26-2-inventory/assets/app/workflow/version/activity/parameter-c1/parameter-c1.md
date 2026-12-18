# parameter

- componentType: `parameter`
- identifierRequired: false
- appliesWhen: `activity[identification.type] = invokeWorkflow`

## Properties

### identification (direct group)

- `name` — `<@parameter>`; —; Yes; —; —; lovType=COMPONENT; —;

### parameter

- `ignoreOutput` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;

### value

- `type` — `<STRING>`; —; Yes; `item`; `<enum:[staticValue:"Static Value", item:"Item", sqlQuery:"SQL Query (return single value)", expression:"Expression", functionBody:"Function Body", preference:"Preference", default:"Default", null:"Null"]>`; —; `parameter[parameter.ignoreOutput] = true` or `?`;
- `staticValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = staticValue [explicit]` or `?`;
- `staticValue` — `<STRING>`; —; Yes; —; `<enum:[true:"True", false:"False"]>`; —; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = staticValue [explicit]` or `?`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = sqlQuery [explicit]` or `?`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = item [explicit]` or `parameter[parameter.ignoreOutput] = false [explicit]` or `?`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = expression [explicit]` or `?`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = expression [explicit]` and `parameter[value.language] = sql [explicit]` or `?`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = expression [explicit]` and `parameter[value.language] = plsql [explicit]` or `?`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = expression [explicit]` and `parameter[value.language] = javaScript-mle [explicit]` or `?`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = functionBody [explicit]` or `?`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = functionBody [explicit]` and `parameter[value.language] = plsql [explicit]` or `?`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `parameter[parameter.ignoreOutput] = true` and `parameter[value.type] = functionBody [explicit]` and `parameter[value.language] = javaScript-mle [explicit]` or `?`;
- `formatMask` — `<STRING>`; Format mask to convert the Static or Item value to the data type of the workflow parameter.; No; —; —; maxLength=255; `parameter[parameter.ignoreOutput] = true` and (`parameter[value.type] = staticValue [explicit]` or `parameter[value.type] = item [explicit]`) or `?`;
- `trueValue` — `<STRING>`; —; No; —; —; maxLength=10; `parameter[parameter.ignoreOutput] = true` and (`parameter[value.type] = item [explicit]` or `parameter[value.type] = preference [explicit]`) or `?`;
- `falseValue` — `<STRING>`; —; No; —; —; maxLength=10; `parameter[parameter.ignoreOutput] = true` and (`parameter[value.type] = item [explicit]` or `parameter[value.type] = preference [explicit]`) or `?`;
