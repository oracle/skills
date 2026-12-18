# savedReport

- componentType: `savedReport`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = interactiveGrid`

## Properties

### chart

- `type` — `<STRING>`; —; Yes; —; `<enum:[area:"Area", bar:"Bar", bubble:"Bubble", donut:"Donut", funnel:"Funnel", line:"Line", lineWithArea:"Line with Area", pie:"Pie", polar:"Polar", radar:"Radar", range:"Range", scatter:"Scatter", stock:"Stock"]>`; —; `savedReport[view.chart] = true [explicit]`;
- `label` — `<@column>`; —; Conditional; —; —; lovType=COMPONENT, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"12760071","hasToExist":true,"type":"NOT_EQUALS","value":"range"}]}; `savedReport[view.chart] = true [explicit]`;
- `value` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] != bubble` and `chart[chart.type] != range` and `chart[chart.type] != scatter` and `chart[chart.type] != stock`;
- `valueAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", approxCountDistinct:"Approx. Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] != bubble` and `chart[chart.type] != range` and `chart[chart.type] != scatter` and `chart[chart.type] != stock` and `chart[chart.value] is present`;
- `open` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] = stock`;
- `openAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", approxCountDistinct:"Approx. Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] = stock` and `chart[chart.open] is present`;
- `close` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] = stock`;
- `closeAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", approxCountDistinct:"Approx. Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] = stock` and `chart[chart.close] is present`;
- `high` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `savedReport[view.chart] = true [explicit]` and (`chart[chart.type] = range` or `chart[chart.type] = stock`);
- `highAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", approxCountDistinct:"Approx. Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.high] is present` and (`chart[chart.type] = range` or `chart[chart.type] = stock`);
- `low` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `savedReport[view.chart] = true [explicit]` and (`chart[chart.type] = range` or `chart[chart.type] = stock`);
- `lowAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", approxCountDistinct:"Approx. Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.low] is present` and (`chart[chart.type] = range` or `chart[chart.type] = stock`);
- `volume` — `<@column>`; —; No; —; —; lovType=COMPONENT; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] = stock`;
- `volumeAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", approxCountDistinct:"Approx. Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] = stock` and `chart[chart.volume] is present`;
- `target` — `<@column>`; —; No; —; —; lovType=COMPONENT; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] = funnel`;
- `targetAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", approxCountDistinct:"Approx. Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] = funnel` and `chart[chart.target] is present`;
- `x` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `savedReport[view.chart] = true [explicit]` and (`chart[chart.type] = bubble` or `chart[chart.type] = scatter`);
- `xAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", approxCountDistinct:"Approx. Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.x] is present` and (`chart[chart.type] = bubble` or `chart[chart.type] = scatter`);
- `y` — `<@column>`; —; Yes; —; —; lovType=COMPONENT; `savedReport[view.chart] = true [explicit]` and (`chart[chart.type] = bubble` or `chart[chart.type] = scatter`);
- `yAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", approxCountDistinct:"Approx. Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.y] is present` and (`chart[chart.type] = bubble` or `chart[chart.type] = scatter`);
- `z` — `<@column>`; —; Conditional; —; —; lovType=COMPONENT, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"12760071","hasToExist":true,"type":"EQUALS","value":"bubble"}]}; `savedReport[view.chart] = true [explicit]` and (`chart[chart.type] = bubble` or `chart[chart.type] = bar` or `chart[chart.type] = range`);
- `zAggregation` — `<STRING>`; —; No; —; `<enum:[sum:"Sum", average:"Average", count:"Count", countDistinct:"Count Distinct", approxCountDistinct:"Approx. Count Distinct", min:"Minimum", max:"Maximum", median:"Median"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.z] is present` and (`chart[chart.type] = bubble` or `chart[chart.type] = bar` or `chart[chart.type] = range`);
- `series` — `<@column>`; —; No; —; —; lovType=COMPONENT; `savedReport[view.chart] = true [explicit]` and (`chart[chart.type] = area` or `chart[chart.type] = bar` or `chart[chart.type] = line` or `chart[chart.type] = lineWithArea` or `chart[chart.type] = range` or `chart[chart.type] = scatter`);
- `stacked` — `<BOOLEAN>`; —; Yes; `false`; —; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.series] is present` and (`chart[chart.type] = area` or `chart[chart.type] = bar` or `chart[chart.type] = line` or `chart[chart.type] = lineWithArea` or `chart[chart.type] = range` or `chart[chart.type] = scatter`);

### identification (direct group)

- `visibility` — `<STRING>`; —; Yes; —; `<enum:[primary:"Primary", alternative:"Alternative", public:"Public", private:"Private"]>`; —; —;
- `name` — `<STRING>`; Displays the name of the Saved Report.; Conditional; —; —; maxLength=255, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"1117","hasToExist":true,"type":"NOT_EQUALS","value":"PRIMARY"}]}; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, metadataValidation=`{"regExp":"^[_abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0-9-]*$","error":{"en":"Static Identifier contains invalid characters. Only letters, numbers and underscores are supported."}}`; —;

### view

- `chart` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `default` — `<STRING>`; —; Yes; —; `<enum:[icon:"Icon", grid:"Grid", detail:"Detail", chart:"Chart"]>`; —; —;
- `rowsPerPage` — `<STRING>`; —; No; —; —; —; —;
- `stretchColumns` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `settingsAreaExpanded` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### singleRowView

- `excludeNullValues` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `displayedColumns` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### flashback

- `minutesAgo` — `<NUMBER>`; —; No; —; —; —; —;
- `enabled` — `<BOOLEAN>`; —; Yes; `true`; —; —; `savedReport[flashback.minutesAgo] is present`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### axisTitle

- `label` — `<STRING>`; —; No; —; —; maxLength=255; `savedReport[view.chart] = true [explicit]` and (`chart[chart.type] = area` or `chart[chart.type] = bar` or `chart[chart.type] = bubble` or `chart[chart.type] = line` or `chart[chart.type] = lineWithArea` or `chart[chart.type] = range` or `chart[chart.type] = scatter`);
- `value` — `<STRING>`; —; No; —; —; maxLength=255; `savedReport[view.chart] = true [explicit]` and (`chart[chart.type] = area` or `chart[chart.type] = bar` or `chart[chart.type] = bubble` or `chart[chart.type] = line` or `chart[chart.type] = lineWithArea` or `chart[chart.type] = range` or `chart[chart.type] = scatter`);
- `decimalPlaces` — `<INTEGER>`; —; No; —; —; —; `savedReport[view.chart] = true [explicit]` and (`chart[chart.type] = area` or `chart[chart.type] = bar` or `chart[chart.type] = bubble` or `chart[chart.type] = donut` or `chart[chart.type] = line` or `chart[chart.type] = lineWithArea` or `chart[chart.type] = pie` or `chart[chart.type] = range` or `chart[chart.type] = scatter`);

### sort

- `by` — `<STRING>`; —; Yes; `label`; `<enum:[label:"Label", value:"Value", high:"High", low:"Low", target:"Target", x:"X", y:"Y", z:"Z"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] != stock`;
- `direction` — `<STRING>`; —; Yes; `asc`; `<enum:[asc:"Ascending", desc:"Descending"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] != stock`;
- `nulls` — `<STRING>`; —; Yes; `first`; `<enum:[first:"First", last:"Last"]>`; —; `savedReport[view.chart] = true [explicit]` and `chart[chart.type] != stock`;

### chartAppearance

- `orientation` — `<STRING>`; —; Yes; `vertical`; `<enum:[vertical:"Vertical", horizontal:"Horizontal"]>`; —; `savedReport[view.chart] = true [explicit]` and (`chart[chart.type] = area` or `chart[chart.type] = bar` or `chart[chart.type] = funnel` or `chart[chart.type] = line` or `chart[chart.type] = lineWithArea` or `chart[chart.type] = range`);
