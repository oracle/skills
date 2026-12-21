# groupBySort

- componentType: `groupBySort`
- identifierRequired: false
- appliesWhen: `savedReport[view.groupBy] = true` and `region[identification.type] = interactiveReport`

## Properties

### identification (direct group)

- `column` — `<STRING>`; —; Yes; —; —; maxLength=128; —;

### sort

- `direction` — `<STRING>`; —; Yes; `asc`; `<enum:[asc:"Ascending", desc:"Descending"]>`; —; —;
- `nulls` — `<STRING>`; —; No; —; `<enum:[first:"First", last:"Last"]>`; —; —;
- `sequence` — `<INTEGER>`; —; Yes; —; —; —; —;
