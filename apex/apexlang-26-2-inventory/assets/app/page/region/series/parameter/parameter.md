# parameter

- componentType: `parameter`
- identifierRequired: false
- appliesWhen: `series[source.location] = restSource` and `series[source.restSource] is present` and `series[restSynchronization.useLocalTable] = false` and `region[identification.type] = chart`

## Properties

### identification (direct group)

- `name` — `<@parameter>`; —; Yes; —; —; lovType=COMPONENT; —;

### parameter

- `ignoreOutput` — `<BOOLEAN>`; —; Yes; `true`; —; —; ?;

### value

- `type` — `<STRING>`; —; Yes; —; `<enum:[staticValue:"Static Value", restSourceDefault:"REST Source Default", item:"Item", sqlQuery:"SQL Query (return single value)", expression:"Expression", functionBody:"Function Body", collectionClob:"Collection (CLOB)", preference:"Preference", parentColumn:"Parent Column", null:"Null"]>`; deprecatedValues=collectionClob; —;
- `staticValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `parameter[value.type] = staticValue`;
- `staticValue` — `<STRING>`; —; Yes; —; `<enum:[true:"True", false:"False"]>`; —; `parameter[value.type] = staticValue`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `parameter[value.type] = sqlQuery`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `parameter[value.type] = item`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `parameter[value.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `parameter[value.type] = expression` and `parameter[value.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `parameter[value.type] = expression` and `parameter[value.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `parameter[value.type] = expression` and `parameter[value.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `parameter[value.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `parameter[value.type] = functionBody` and `parameter[value.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `parameter[value.type] = functionBody` and `parameter[value.language] = javaScript-mle [explicit]`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `parameter[value.type] = preference`;
- `name` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `parameter[value.type] = collectionClob`;
- `formatMask` — `<STRING>`; Format mask to convert the Static, Item or Preference value to the data type of the REST Source Parameter.; No; —; —; maxLength=255; `parameter[value.type] = staticValue` or `parameter[value.type] = item` or `parameter[value.type] = preference`;
- `trueValue` — `<STRING>`; —; No; —; —; maxLength=10; `parameter[value.type] = item` or `parameter[value.type] = preference`;
- `falseValue` — `<STRING>`; —; No; —; —; maxLength=10; `parameter[value.type] = item` or `parameter[value.type] = preference`;
- `column` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `parameter[value.type] = parentColumn`;
