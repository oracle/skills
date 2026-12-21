# filter

- componentType: `filter`
- identifierRequired: false
- appliesWhen: `region[identification.type] = interactiveGrid`

## Properties

### condition (direct group)

- `type` — `<STRING>`; —; Yes; `column`; `<enum:[column:"Column", rowSearch:"Row Search"]>`; —; —;
- `search` — `<STRING>`; —; Yes; —; —; maxLength=4000; `filter[condition.type] = rowSearch [explicit]`;
- `column` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `filter[condition.type] = column [explicit]`;
- `operator` — `<STRING>`; —; Yes; `equals`; `<enum:[equals:"equals", notEquals:"not equals", greaterThan:"greater than", greaterThanOrEquals:"greater than or equals", lessThan:"less than", lessThanOrEquals:"less than or equals", isEmpty:"is empty", isNotEmpty:"is not empty", in:"in", notIn:"not in", between:"between", notBetween:"not between", contains:"contains", doesNotContain:"does not contain", startsWith:"starts with", doesNotStartWith:"does not start with", matchesRegexp:"matches regular expression", inTheLast:"in the last", notInTheLast:"not in the last", inTheNext:"in the next", notInTheNext:"not in the next"]>`; —; `filter[condition.type] = column [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `filter[condition.type] = column [explicit]` and `filter[condition.operator] != isEmpty` and `filter[condition.operator] != isNotEmpty` and `filter[condition.operator] != between` and `filter[condition.operator] != notBetween` and `filter[condition.operator] != inTheLast` and `filter[condition.operator] != notInTheLast` and `filter[condition.operator] != inTheNext` and `filter[condition.operator] != notInTheNext`;
- `from` — `<STRING>`; —; Yes; —; —; maxLength=1900; `filter[condition.type] = column [explicit]` and (`filter[condition.operator] = between [explicit]` or `filter[condition.operator] = notBetween [explicit]`);
- `to` — `<STRING>`; —; Yes; —; —; maxLength=1900; `filter[condition.type] = column [explicit]` and (`filter[condition.operator] = between [explicit]` or `filter[condition.operator] = notBetween [explicit]`);
- `value` — `<NUMBER>`; —; Yes; —; —; —; `filter[condition.type] = column [explicit]` and (`filter[condition.operator] = inTheLast [explicit]` or `filter[condition.operator] = notInTheLast [explicit]` or `filter[condition.operator] = inTheNext [explicit]` or `filter[condition.operator] = notInTheNext [explicit]`);
- `unit` — `<STRING>`; —; Yes; —; `<enum:[min:"minutes", hours:"hours", days:"days", weeks:"weeks", months:"months", years:"years"]>`; —; `filter[condition.type] = column [explicit]` and (`filter[condition.operator] = inTheLast [explicit]` or `filter[condition.operator] = notInTheLast [explicit]` or `filter[condition.operator] = inTheNext [explicit]` or `filter[condition.operator] = notInTheNext [explicit]`);
- `caseSensitive` — `<BOOLEAN>`; —; Yes; `false`; —; —; `filter[condition.type] = rowSearch [explicit]` or `filter[condition.type] = column [explicit]` and (`filter[condition.operator] = contains [explicit]` or `filter[condition.operator] = doesNotContain [explicit]` or `filter[condition.operator] = startsWith [explicit]` or `filter[condition.operator] = doesNotStartWith [explicit]` or `filter[condition.operator] = matchesRegexp [explicit]`);

### advanced

- `enabled` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
