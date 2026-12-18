# transformationRule

- componentType: `transformationRule`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `legacyDataLoadDefinition[validation.skipValidation] = false`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### execution

- `sequence` — `<NUMBER>`; Specify the sequence for the transformation rule. The sequence determines the order of evaluation.; Yes; —; —; —; —;

### transformation

- `columnNames` — `<STRING>`; —; Yes; —; —; acceptsArray; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[upperCase:"To Upper Case", lowerCase:"To Lower Case", replace:"Replace", trim:"Trim", leftTrim:"Left Trim", rightTrim:"Right Trim", singleWhitespace:"Single Whitespace", plsqlExpression:"PLSQL Expression", plsqlFunctionBody:"PLSQL Function Body", sqlQuerySingleValue:"SQL Query (return single value)", sqlQueryMultipleValues:"SQL Query (return colon separated value)"]>`; —; —;
- `trim` — `<STRING>`; —; Yes; `both`; `<enum:[trailing:"Trailing", leading:"Leading", both:"Both"]>`; —; `transformationRule[transformation.type] = trim`;
- `find` — `<STRING>`; Specify the string that should be found in the column value.; Yes; —; —; maxLength=4000; `transformationRule[transformation.type] = replace`;
- `replaceWith` — `<STRING>`; Specify the string that should replace the string found in the column value.; No; —; —; maxLength=4000; `transformationRule[transformation.type] = replace`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `transformationRule[transformation.type] = plsqlExpression`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `transformationRule[transformation.type] = sqlQuerySingleValue` or `transformationRule[transformation.type] = sqlQueryMultipleValues`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `transformationRule[transformation.type] = plsqlFunctionBody`;
- `trimChars` — `<STRING>`; —; No; —; —; maxLength=4000; `transformationRule[transformation.type] = leftTrim` or `transformationRule[transformation.type] = rightTrim` or `transformationRule[transformation.type] = trim`;

### error

- `errorMessage` — `<STRING>`; Enter the text to be displayed if the transformation rule fails.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; Static ID for this search configuration. The static ID is used when using the search configuration in a programmatic context, with the APEX_SEARCH package.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
