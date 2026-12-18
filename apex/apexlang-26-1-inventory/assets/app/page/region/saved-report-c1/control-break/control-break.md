# controlBreak

- componentType: `controlBreak`
- identifierRequired: false
- appliesWhen: `region[identification.type] = interactiveGrid`

## Properties

### identification (direct group)

- `column` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; —;

### sort

- `direction` — `<STRING>`; —; Yes; `asc`; `<enum:[asc:"Ascending", desc:"Descending"]>`; —; —;
- `nulls` — `<STRING>`; —; No; —; `<enum:[first:"First", last:"Last"]>`; —; —;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### advanced

- `enabled` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
