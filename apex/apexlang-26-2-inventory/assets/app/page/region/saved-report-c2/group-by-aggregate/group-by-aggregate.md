# groupByAggregate

- componentType: `groupByAggregate`
- identifierRequired: false
- appliesWhen: `savedReport[view.groupBy] = true` and `region[identification.type] = interactiveReport`

## Properties

### heading (direct group)

- `heading` — `<STRING>`; —; No; —; —; maxLength=4000; —;

### aggregate

- `function` — `<STRING>`; —; Yes; `sum`; `<enum:[sum:"Sum", average:"Average", max:"Maximum", min:"Minimum", median:"Median", count:"Count", countDistinct:"Count Distinct", percentOfTotalSum:"Percent of Total Sum", percentOfTotalCount:"Percent of Total Count"]>`; —; —;
- `column` — `<STRING>`; —; Yes; —; —; maxLength=128; `groupByAggregate[aggregate.function] != count` and `groupByAggregate[aggregate.function] != countDistinct` and `groupByAggregate[aggregate.function] != percentOfTotalCount`;
- `column` — `<STRING>`; —; Conditional; —; —; maxLength=128, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"12760114","hasToExist":true,"type":"EQUALS","value":"COUNT_DISTINCT"}]}; `groupByAggregate[aggregate.function] = count [explicit]` or `groupByAggregate[aggregate.function] = countDistinct [explicit]` or `groupByAggregate[aggregate.function] = percentOfTotalCount [explicit]`;
- `displaySum` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### appearance

- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; —;

### layout

- `sequence` — `<INTEGER>`; —; Yes; —; —; —; —;
