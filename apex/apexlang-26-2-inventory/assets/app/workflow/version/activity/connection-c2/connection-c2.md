# connection

- componentType: `connection`
- identifierRequired: false
- appliesWhen: `activity[identification.type] = switch` or `activity[identification.type] = draftSwitch`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Name of this workflow switch activity branch.; Yes; —; —; maxLength=255; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; `activity[switch.type] = checkWorkflowVar [explicit]` or `activity[switch.type] = case [explicit]` or `activity[switch.type] = if [explicit]`;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[rowsReturned:"Rows returned", noRowsReturned:"No Rows returned", expression:"Expression", functionBody:"Function Body", variable=value:"Variable = Value", variable!=value:"Variable != Value", variableIsNull:"Variable is NULL", variableIsNotNull:"Variable is NOT NULL", variableIsZero:"Variable is zero", variableIsNotZero:"Variable is NOT zero", variableIsNullOrZero:"Variable is NULL or zero", variableIsNotNullAndNotZero:"Variable is NOT NULL and NOT zero", variableContainsNoSpaces:"Variable contains no spaces", variableIsNumeric:"Variable is numeric", variableIsNotNumeric:"Variable is NOT numeric", variableIsAlphanumeric:"Variable is alphanumeric", variableIsInColonDelimitedList:"Variable is in colon delimited list", variableIsNotInColonDelimitedList:"Variable is NOT in colon delimited list", textIsContainedInVariable:"Text is contained in Variable", text=value:"Text = Value", text!=value:"Text != Value", textIsContainedInValue:"Text is contained in Value", textIsNotContainedInValue:"Text is NOT contained in Value", never:"Never"]>`; deprecatedValues=textIsContainedInVariable, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue; `activity[switch.type] = if [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activity[switch.type] = if [explicit]` and (`connection[serverSideCondition.type] = rowsReturned` or `connection[serverSideCondition.type] = noRowsReturned`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `activity[switch.type] = if [explicit]` and `connection[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activity[switch.type] = if [explicit]` and `connection[serverSideCondition.type] = expression` and `connection[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[switch.type] = if [explicit]` and `connection[serverSideCondition.type] = expression` and `connection[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `activity[switch.type] = if [explicit]` and `connection[serverSideCondition.type] = expression` and `connection[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `activity[switch.type] = if [explicit]` and `connection[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[switch.type] = if [explicit]` and `connection[serverSideCondition.type] = functionBody` and `connection[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `activity[switch.type] = if [explicit]` and `connection[serverSideCondition.type] = functionBody` and `connection[serverSideCondition.language] = javaScript-mle [explicit]`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `activity[switch.type] = if [explicit]` and (`connection[serverSideCondition.type] = variable=value` or `connection[serverSideCondition.type] = variable!=value` or `connection[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `connection[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `connection[serverSideCondition.type] = variableIsNull` or `connection[serverSideCondition.type] = variableIsNotNull` or `connection[serverSideCondition.type] = variableIsZero` or `connection[serverSideCondition.type] = variableIsNotZero` or `connection[serverSideCondition.type] = variableIsNullOrZero` or `connection[serverSideCondition.type] = variableIsNotNullAndNotZero` or `connection[serverSideCondition.type] = variableContainsNoSpaces` or `connection[serverSideCondition.type] = variableIsNumeric` or `connection[serverSideCondition.type] = variableIsNotNumeric` or `connection[serverSideCondition.type] = variableIsAlphanumeric` or `connection[serverSideCondition.type] = variableIsInColonDelimitedList` or `connection[serverSideCondition.type] = variableIsNotInColonDelimitedList` or `connection[serverSideCondition.type] = textIsContainedInVariable`);
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `activity[switch.type] = if [explicit]` and (`connection[serverSideCondition.type] = textIsContainedInVariable` or `connection[serverSideCondition.type] = textIsContainedInValue` or `connection[serverSideCondition.type] = textIsNotContainedInValue` or `connection[serverSideCondition.type] = text=value` or `connection[serverSideCondition.type] = text!=value`);
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `activity[switch.type] = if [explicit]` and (`connection[serverSideCondition.type] = variable=value` or `connection[serverSideCondition.type] = variable!=value` or `connection[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `connection[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `connection[serverSideCondition.type] = textIsContainedInValue` or `connection[serverSideCondition.type] = textIsNotContainedInValue` or `connection[serverSideCondition.type] = text=value` or `connection[serverSideCondition.type] = text!=value`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `activity[switch.type] = if [explicit]` and (`connection[serverSideCondition.type] = variableIsInColonDelimitedList` or `connection[serverSideCondition.type] = variableIsNotInColonDelimitedList`);

### condition

- `when` — `<STRING>`; —; Yes; —; `<enum:[true:"True", false:"False", null:"Null"]>`; —; `activity[switch.type] = trueFalseCheck [explicit]`;
- `operator` — `<STRING>`; —; Yes; —; `<enum:[=:"Is Equal To", !=:"Is Not Equal To", >:"Is Greater Than", <:"Is Less Than", >=:"Is Greater Than Or Equal To", <=:"Is Less Than Or Equal To", isNotNull:"Is Not Null", isNull:"Is Null", otherwise:"Otherwise"]>`; —; `activity[switch.type] = checkWorkflowVar [explicit]` or `activity[switch.type] = case [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; —; `connection[condition.operator] != otherwise` and `connection[condition.operator] != isNull` and `connection[condition.operator] != isNotNull` and (`activity[switch.type] = checkWorkflowVar [explicit]` or `activity[switch.type] = case [explicit]`);

### activity

- `to` — `<@activity>`; —; Yes; —; —; lovType=COMPONENT; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; `activity[switch.type] = if [explicit]`;

### advanced

- `diagram` — `<STRING>`; —; No; —; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
