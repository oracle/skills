# filter

- componentType: `filter`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = interactiveReport`

## Properties

### condition (direct group)

- `type` — `<STRING>`; —; Yes; `column`; `<enum:[column:"Column", rowSearch:"Row Search", rowExpression:"Row Expression"]>`; —; —;
- `search` — `<STRING>`; —; Yes; —; —; maxLength=4000; `filter[condition.type] = rowSearch [explicit]`;
- `rowExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `filter[condition.type] = rowExpression [explicit]`;
- `column` — `<STRING>`; —; Yes; —; —; maxLength=128; `filter[condition.type] = column [explicit]`;
- `operator` — `<STRING>`; —; Yes; `=`; `<enum:[=:"=", !=:"!=", >:">", >=:">=", <:"<", <=:"<=", between:"between", isNull:"is null", isNotNull:"is not null", like:"like", notLike:"not like", in:"in", notIn:"not in", contains:"contains", doesNotContain:"does not contain", regexp:"matches regular expression", isInTheLast:"is in the last", isNotInTheLast:"is not in the last", isInTheNext:"is in the next", isNotInTheNext:"is not in the next"]>`; —; `filter[condition.type] = column [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `filter[condition.type] = column [explicit]` and `filter[condition.operator] != between` and `filter[condition.operator] != isNull` and `filter[condition.operator] != isNotNull` and `filter[condition.operator] != isInTheLast` and `filter[condition.operator] != isNotInTheLast` and `filter[condition.operator] != isInTheNext` and `filter[condition.operator] != isNotInTheNext`;
- `from` — `<STRING>`; —; Yes; —; —; maxLength=1900; `filter[condition.type] = column [explicit]` and `filter[condition.operator] = between [explicit]`;
- `to` — `<STRING>`; —; Yes; —; —; maxLength=1900; `filter[condition.type] = column [explicit]` and `filter[condition.operator] = between [explicit]`;
- `value` — `<NUMBER>`; —; Yes; —; —; —; `filter[condition.type] = column [explicit]` and (`filter[condition.operator] = isInTheLast [explicit]` or `filter[condition.operator] = isNotInTheLast [explicit]` or `filter[condition.operator] = isInTheNext [explicit]` or `filter[condition.operator] = isNotInTheNext [explicit]`);
- `unit` — `<STRING>`; —; Yes; —; `<enum:[min:"minutes", hours:"hours", days:"days", weeks:"weeks", months:"months", years:"years"]>`; —; `filter[condition.type] = column [explicit]` and (`filter[condition.operator] = isInTheLast [explicit]` or `filter[condition.operator] = isNotInTheLast [explicit]` or `filter[condition.operator] = isInTheNext [explicit]` or `filter[condition.operator] = isNotInTheNext [explicit]`);

### identification

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; `filter[condition.type] = rowExpression [explicit]`;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `enabled` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
