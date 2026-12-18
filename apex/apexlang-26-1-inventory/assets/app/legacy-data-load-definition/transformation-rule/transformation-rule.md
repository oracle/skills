# transformationRule

- componentType: `transformationRule`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `legacyDataLoadDefinition[validation.skipValidation] = false`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### transformation

- `columnNames` — `<STRING>`; —; Yes; —; —; acceptsArray; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[upperCase:"To Upper Case", lowerCase:"To Lower Case", replace:"Replace", trim:"Trim", leftTrim:"Left Trim", rightTrim:"Right Trim", singleWhitespace:"Single Whitespace", plsqlExpression:"PLSQL Expression", plsqlFunctionBody:"PLSQL Function Body", sqlQuerySingleValue:"SQL Query (return single value)", sqlQueryMultipleValues:"SQL Query (return colon separated value)"]>`; —; —;
- `trim` — `<STRING>`; —; Yes; `both`; `<enum:[trailing:"Trailing", leading:"Leading", both:"Both"]>`; —; `transformationRule[transformation.type] = trim`;
- `find` — `<STRING>`; —; Yes; —; —; maxLength=4000; `transformationRule[transformation.type] = replace`;
- `replaceWith` — `<STRING>`; —; No; —; —; maxLength=4000; `transformationRule[transformation.type] = replace`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `transformationRule[transformation.type] = plsqlExpression`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `transformationRule[transformation.type] = sqlQuerySingleValue` or `transformationRule[transformation.type] = sqlQueryMultipleValues`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `transformationRule[transformation.type] = plsqlFunctionBody`;
- `trimChars` — `<STRING>`; —; No; —; —; maxLength=4000; `transformationRule[transformation.type] = leftTrim` or `transformationRule[transformation.type] = rightTrim` or `transformationRule[transformation.type] = trim`;

### error

- `errorMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
