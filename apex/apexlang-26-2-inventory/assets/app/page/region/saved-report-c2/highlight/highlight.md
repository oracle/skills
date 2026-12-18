# highlight

- componentType: `highlight`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = interactiveReport`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; No; —; —; maxLength=255; —;

### condition

- `column` — `<STRING>`; —; Yes; —; —; maxLength=128; —;
- `operator` — `<STRING>`; —; Yes; `=`; `<enum:[=:"=", !=:"!=", >:">", >=:">=", <:"<", <=:"<=", between:"between", isNull:"is null", isNotNull:"is not null", like:"like", notLike:"not like", in:"in", notIn:"not in", contains:"contains", doesNotContain:"does not contain", regexp:"matches regular expression", isInTheLast:"is in the last", isNotInTheLast:"is not in the last", isInTheNext:"is in the next", isNotInTheNext:"is not in the next"]>`; —; —;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `highlight[condition.operator] != between` and `highlight[condition.operator] != isNull` and `highlight[condition.operator] != isNotNull` and `highlight[condition.operator] != isInTheLast` and `highlight[condition.operator] != isNotInTheLast` and `highlight[condition.operator] != isInTheNext` and `highlight[condition.operator] != isNotInTheNext`;
- `from` — `<STRING>`; —; Yes; —; —; maxLength=1900; `highlight[condition.operator] = between [explicit]`;
- `to` — `<STRING>`; —; Yes; —; —; maxLength=1900; `highlight[condition.operator] = between [explicit]`;
- `value` — `<NUMBER>`; —; Yes; —; —; —; `highlight[condition.operator] = isInTheLast [explicit]` or `highlight[condition.operator] = isNotInTheLast [explicit]` or `highlight[condition.operator] = isInTheNext [explicit]` or `highlight[condition.operator] = isNotInTheNext [explicit]`;
- `unit` — `<STRING>`; —; Yes; —; `<enum:[min:"minutes", hours:"hours", days:"days", weeks:"weeks", months:"months", years:"years"]>`; —; `highlight[condition.operator] = isInTheLast [explicit]` or `highlight[condition.operator] = isNotInTheLast [explicit]` or `highlight[condition.operator] = isInTheNext [explicit]` or `highlight[condition.operator] = isNotInTheNext [explicit]`;

### highlight

- `type` — `<STRING>`; —; Yes; `row`; `<enum:[row:"Row", cell:"Cell"]>`; —; —;

### colors

- `background` — `<STRING>`; —; No; —; —; maxLength=30; —;
- `text` — `<STRING>`; —; No; —; —; maxLength=30; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `enabled` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
