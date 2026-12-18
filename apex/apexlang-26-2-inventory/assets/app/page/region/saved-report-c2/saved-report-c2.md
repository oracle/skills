# savedReport

- componentType: `savedReport`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = interactiveReport`

## Properties

### chart

- `type` — `<STRING>`; —; Yes; `bar`; `<enum:[bar:"Bar", lineWithArea:"Line with Area", pie:"Pie", line:"Line"]>`; —; `savedReport[view.chart] = true [explicit]`;
- `label` — `<STRING>`; —; Yes; —; —; maxLength=128; `savedReport[view.chart] = true [explicit]`;
- `value` — `<STRING>`; —; Conditional; —; —; maxLength=128, metadataRequired={"hasToExist":false,"operator":"OR","conditions":[{"propertyId":"12760020","hasToExist":true,"type":"NOT_EQUALS","value":"COUNT"},{"propertyId":"12760020","hasToExist":true,"type":"NULL"}]}; `savedReport[view.chart] = true [explicit]`;
- `valueAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", min:"Minimum", max:"Maximum", count:"Count"]>`; —; `savedReport[view.chart] = true [explicit]`;

### identification (direct group)

- `visibility` — `<STRING>`; —; Yes; —; `<enum:[primaryDefault:"Primary Default", alternativeDefault:"Alternative Default", public:"Public", private:"Private"]>`; —; —;
- `name` — `<STRING>`; Displays the name of the Saved Report.; Yes; —; —; maxLength=255; `savedReport[identification.visibility] != primaryDefault`;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, metadataValidation=`{"regExp":"^[_abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0-9-]*$","error":{"en":"Static Identifier contains invalid characters. Only letters, numbers and underscores are supported."}}`; —;

### axisTitle

- `label` — `<STRING>`; —; No; —; —; maxLength=255; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] != pie [explicit]`;
- `value` — `<STRING>`; —; No; —; —; maxLength=255; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] != pie [explicit]`;

### description

- `description` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### settings

- `appUser` — `<STRING>`; —; Yes; —; —; maxLength=255; `savedReport[identification.visibility] = public`;

### sort

- `by` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", valueAsc:"Value Ascending", valueDesc:"Value Descending", labelAsc:"Label Ascending", labelDesc:"Label Descending"]>`; —; `savedReport[view.chart] = true [explicit]`;

### view

- `chart` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `groupBy` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `pivot` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `default` — `<STRING>`; —; Yes; `report`; `<enum:[report:"Report", icon:"Icon", detail:"Detail", chart:"Chart", groupBy:"Group By", pivot:"Pivot"]>`; —; —;
- `rowsPerPage` — `<STRING>`; —; No; —; —; —; —;

### chartAppearance

- `orientation` — `<STRING>`; —; Yes; `vertical`; `<enum:[vertical:"Vertical", horizontal:"Horizontal"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] != pie [explicit]`;

### flashback

- `minutesAgo` — `<NUMBER>`; —; No; —; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.flashback] = true [explicit]`;
- `enabled` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.flashback] = true [explicit]` and `savedReport[flashback.minutesAgo] is present`;
