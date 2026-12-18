# activityVariable

- componentType: `activityVariable`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, textCase=UPPER, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### label

- `label` — `<STRING>`; An end-user friendly name of the workflow variable.; Yes; —; —; maxLength=4000; —;

### parameter

- `dataType` — `<STRING>`; —; Yes; `varchar2`; `<enum:[varchar2:"VARCHAR2", timestamp:"TIMESTAMP", timestampWithLocalTimeZone:"TIMESTAMP WITH LOCAL TIME ZONE", timestampWithTimeZone:"TIMESTAMP WITH TIME ZONE", number:"NUMBER", boolean:"BOOLEAN", clob:"CLOB"]>`; maxLength=128; —;

### value

- `type` — `<STRING>`; —; Yes; `null`; `<enum:[staticValue:"Static Value", item:"Item", sqlQuery:"SQL Query (return single value)", expression:"Expression", functionBody:"Function Body", null:"Null"]>`; —; —;
- `staticValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `activityVariable[value.type] = staticValue [explicit]` and `activityVariable[parameter.dataType] != boolean [explicit]`;
- `staticValue` — `<STRING>`; —; Yes; —; `<enum:[true:"True", false:"False"]>`; —; `activityVariable[value.type] = staticValue [explicit]` and `activityVariable[parameter.dataType] = boolean [explicit]`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `activityVariable[value.type] = item [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activityVariable[value.type] = sqlQuery [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `activityVariable[value.type] = expression [explicit]`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activityVariable[value.type] = expression [explicit]` and `activityVariable[value.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activityVariable[value.type] = expression [explicit]` and `activityVariable[value.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `activityVariable[value.type] = expression [explicit]` and `activityVariable[value.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `activityVariable[value.type] = functionBody [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activityVariable[value.type] = functionBody [explicit]` and `activityVariable[value.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `activityVariable[value.type] = functionBody [explicit]` and `activityVariable[value.language] = javaScript-mle [explicit]`;

### displayFormatMasks

- `sessionStateFormatMask` — `<STRING>`; Format mask to be used to convert the workflow variable into a NUMBER or TIMESTAMP and back into a VARCHAR2 when the parameter is used in a bind variable or substitution string.; No; —; —; maxLength=255; `activityVariable[parameter.dataType] = number [explicit]` or `activityVariable[parameter.dataType] = timestamp [explicit]` or `activityVariable[parameter.dataType] = timestampWithTimeZone [explicit]` or `activityVariable[parameter.dataType] = timestampWithLocalTimeZone [explicit]`;
- `trueValue` — `<STRING>`; —; No; —; —; maxLength=10; `activityVariable[parameter.dataType] = boolean [explicit]` and `activityVariable[value.type] != staticValue`;
- `falseValue` — `<STRING>`; —; No; —; —; maxLength=10; `activityVariable[parameter.dataType] = boolean [explicit]` and `activityVariable[value.type] != staticValue`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
