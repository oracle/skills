# pivotAggregate

- componentType: `pivotAggregate`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `savedReport[view.pivot] = true` and `region[identification.type] = interactiveReport`

## Properties

### heading (direct group)

- `heading` — `<STRING>`; Identifies the aggregate column label; No; —; —; maxLength=4000; —;

### aggregate

- `function` — `<STRING>`; —; Yes; —; `<enum:[sum:"Sum", average:"Average", max:"Maximum", min:"Minimum", median:"Median", count:"Count", countDistinct:"Count Distinct", ratioToReportSum:"Ratio To Report Sum", ratioToReportCount:"Ratio To Report Count"]>`; —; —;
- `column` — `<STRING>`; —; Yes; —; —; maxLength=128; `pivotAggregate[aggregate.function] != count` and `pivotAggregate[aggregate.function] != countDistinct` and `pivotAggregate[aggregate.function] != ratioToReportCount`;
- `column` — `<STRING>`; —; Conditional; —; —; maxLength=128, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"12760063","hasToExist":true,"type":"EQUALS","value":"COUNT_DISTINCT"}]}; `pivotAggregate[aggregate.function] = count` or `pivotAggregate[aggregate.function] = countDistinct` or `pivotAggregate[aggregate.function] = ratioToReportCount`;
- `displaySum` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### appearance

- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; —;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
