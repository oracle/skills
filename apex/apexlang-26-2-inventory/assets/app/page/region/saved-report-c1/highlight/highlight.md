# highlight

- componentType: `highlight`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = interactiveGrid`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=40; —;

### condition

- `type` — `<STRING>`; —; Yes; `column`; `<enum:[column:"Column", rowSearch:"Row Search"]>`; —; —;
- `search` — `<STRING>`; —; Yes; —; —; maxLength=4000; `highlight[condition.type] = rowSearch [explicit]`;
- `column` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `highlight[condition.type] = column [explicit]`;
- `operator` — `<STRING>`; —; Yes; `equals`; `<enum:[equals:"equals", notEquals:"not equals", greaterThan:"greater than", greaterThanOrEquals:"greater than or equals", lessThan:"less than", lessThanOrEquals:"less than or equals", isEmpty:"is empty", isNotEmpty:"is not empty", in:"in", notIn:"not in", between:"between", notBetween:"not between", contains:"contains", doesNotContain:"does not contain", startsWith:"starts with", doesNotStartWith:"does not start with", matchesRegexp:"matches regular expression", inTheLast:"in the last", notInTheLast:"not in the last", inTheNext:"in the next", notInTheNext:"not in the next"]>`; —; `highlight[condition.type] = column [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `highlight[condition.type] = column [explicit]` and `highlight[condition.operator] != isEmpty` and `highlight[condition.operator] != isNotEmpty` and `highlight[condition.operator] != between` and `highlight[condition.operator] != notBetween` and `highlight[condition.operator] != inTheLast` and `highlight[condition.operator] != notInTheLast` and `highlight[condition.operator] != inTheNext` and `highlight[condition.operator] != notInTheNext`;
- `from` — `<STRING>`; —; Yes; —; —; maxLength=1900; `highlight[condition.type] = column [explicit]` and (`highlight[condition.operator] = between [explicit]` or `highlight[condition.operator] = notBetween [explicit]`);
- `to` — `<STRING>`; —; Yes; —; —; maxLength=1900; `highlight[condition.type] = column [explicit]` and (`highlight[condition.operator] = between [explicit]` or `highlight[condition.operator] = notBetween [explicit]`);
- `value` — `<NUMBER>`; —; Yes; —; —; —; `highlight[condition.type] = column [explicit]` and (`highlight[condition.operator] = inTheLast [explicit]` or `highlight[condition.operator] = notInTheLast [explicit]` or `highlight[condition.operator] = inTheNext [explicit]` or `highlight[condition.operator] = notInTheNext [explicit]`);
- `unit` — `<STRING>`; —; Yes; —; `<enum:[min:"minutes", hours:"hours", days:"days", weeks:"weeks", months:"months", years:"years"]>`; —; `highlight[condition.type] = column [explicit]` and (`highlight[condition.operator] = inTheLast [explicit]` or `highlight[condition.operator] = notInTheLast [explicit]` or `highlight[condition.operator] = inTheNext [explicit]` or `highlight[condition.operator] = notInTheNext [explicit]`);
- `caseSensitive` — `<BOOLEAN>`; —; Yes; `false`; —; —; `highlight[condition.type] = rowSearch [explicit]` or `highlight[condition.type] = column [explicit]` and (`highlight[condition.operator] = contains [explicit]` or `highlight[condition.operator] = doesNotContain [explicit]` or `highlight[condition.operator] = startsWith [explicit]` or `highlight[condition.operator] = doesNotStartWith [explicit]` or `highlight[condition.operator] = matchesRegexp [explicit]`);

### highlight

- `type` — `<STRING>`; —; Yes; `row`; `<enum:[row:"Row", cell:"Cell"]>`; —; —;
- `column` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `highlight[highlight.type] = cell [explicit]`;

### colors

- `background` — `<STRING>`; —; No; —; —; maxLength=30; —;
- `text` — `<STRING>`; —; No; —; —; maxLength=30; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `enabled` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
