# axis

- componentType: `axis`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = chart` and (`attributes[chart.type] = area` or `attributes[chart.type] = bar` or `attributes[chart.type] = boxPlot` or `attributes[chart.type] = bubble` or `attributes[chart.type] = combination` or `attributes[chart.type] = gantt` or `attributes[chart.type] = line` or `attributes[chart.type] = lineWithArea` or `attributes[chart.type] = polar` or `attributes[chart.type] = radar` or `attributes[chart.type] = range` or `attributes[chart.type] = scatter` or `attributes[chart.type] = stock`)

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; `<enum:[x:"x", y:"y", y2:"y2", major:"major", minor:"minor"]>`; —; —;
- `showAxis` — `<BOOLEAN>`; —; Yes; `true`; —; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2` or `axis[identification.name] = major`;
- `title` — `<STRING>`; Enter a title for the axis. This title describes the information being represented on the axis of your chart.; No; —; —; maxLength=255; —;

### timeScale

- `scale` — `<STRING>`; —; Yes; —; `<enum:[seconds:"Seconds", minutes:"Minutes", hours:"Hours", days:"Days", weeks:"Weeks", months:"Months", quarters:"Quarters", years:"Years"]>`; —; `axis[identification.name] = major` or `axis[identification.name] = minor`;

### zoomScale

- `seconds` — `<BOOLEAN>`; —; Yes; `false`; —; —; `axis[identification.name] = major` or `axis[identification.name] = minor`;
- `minutes` — `<BOOLEAN>`; —; Yes; `false`; —; —; `axis[identification.name] = major` or `axis[identification.name] = minor`;
- `hours` — `<BOOLEAN>`; —; Yes; `false`; —; —; `axis[identification.name] = major` or `axis[identification.name] = minor`;
- `days` — `<BOOLEAN>`; —; Yes; `true`; —; —; `axis[identification.name] = major` or `axis[identification.name] = minor`;
- `weeks` — `<BOOLEAN>`; —; Yes; `true`; —; —; `axis[identification.name] = major` or `axis[identification.name] = minor`;
- `months` — `<BOOLEAN>`; —; Yes; `true`; —; —; `axis[identification.name] = major` or `axis[identification.name] = minor`;
- `quarters` — `<BOOLEAN>`; —; Yes; `true`; —; —; `axis[identification.name] = major` or `axis[identification.name] = minor`;
- `years` — `<BOOLEAN>`; —; Yes; `false`; —; —; `axis[identification.name] = major` or `axis[identification.name] = minor`;

### title

- `fontFamily` — `<STRING>`; —; No; —; `<enum:[arial:"Arial", arialBlack:"Arial Black", bookman:"Bookman", comicSansMs:"Comic Sans MS", courier:"Courier", courierNew:"Courier New", garamond:"Garamond", georgia:"Georgia", helvetica:"Helvetica", impact:"Impact", palatino:"Palatino", times:"Times", timesNewRoman:"Times New Roman", trebuchetMs:"Trebuchet MS", verdana:"Verdana"]>`; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `fontStyle` — `<STRING>`; —; No; —; `<enum:[normal:"Normal", italic:"Italic", oblique:"Oblique"]>`; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `fontSize` — `<STRING>`; —; No; —; `<enum:[8:"8", 10:"10", 12:"12", 14:"14", 16:"16", 18:"18", 20:"20", 22:"22"]>`; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `fontColor` — `<STRING>`; —; No; —; —; maxLength=255; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;

### value

- `min` — `<NUMBER>`; —; No; —; —; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `max` — `<NUMBER>`; —; No; —; —; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `format` — `<STRING>`; —; No; —; `<enum:[dateShort:"Date - Short", dateMedium:"Date - Medium", dateLong:"Date - Long", dateFull:"Date - Full", timeShort:"Time - Short", timeMedium:"Time - Medium", timeLong:"Time - Long", timeFull:"Time - Full", datetimeShort:"DateTime - Short", datetimeMedium:"DateTime - Medium", datetimeLong:"DateTime - Long", datetimeFull:"DateTime - Full", decimal:"Decimal", currency:"Currency", percent:"Percent"]>`; —; —;
- `decimalPlaces` — `<INTEGER>`; —; No; —; —; —; (`axis[value.format] = decimal` or `axis[value.format] = currency` or `axis[value.format] = percent`) and (`axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`);
- `currency` — `<STRING>`; —; No; —; —; maxLength=128; `axis[value.format] = currency` and (`axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`);
- `pattern` — `<STRING>`; —; No; —; —; maxLength=30; `axis[value.format] is present` and (`axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2` or `axis[identification.name] = major` or `axis[identification.name] = minor`);
- `formatScaling` — `<STRING>`; —; Yes; `auto`; `<enum:[none:"None", auto:"Automatic", thousand:"Thousand", million:"Million", billion:"Billion", trillion:"Trillion", quadrillion:"Quadrillion"]>`; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `baselineScaling` — `<STRING>`; —; Yes; `zero`; `<enum:[min:"Minimum", zero:"Zero"]>`; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `scale` — `<STRING>`; —; Yes; `linear`; `<enum:[linear:"Linear", log:"Log"]>`; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `step` — `<NUMBER>`; —; No; —; —; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;

### appearance

- `position` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", start:"Start", end:"End", top:"Top", bottom:"Bottom"]>`; —; `axis[identification.name] != x` and `axis[identification.name] != major` and `axis[identification.name] != minor`;

### majorTicks

- `show` — `<STRING>`; —; Yes; `true`; `<enum:[auto:"Automatic", true:"Yes", false:"No"]>`; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `minStep` — `<NUMBER>`; —; No; —; —; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;

### minorTicks

- `show` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", true:"Yes", false:"No"]>`; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `step` — `<NUMBER>`; —; No; —; —; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;

### tickLabel

- `show` — `<BOOLEAN>`; —; Yes; `true`; —; —; `axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`;
- `rotation` — `<BOOLEAN>`; —; Yes; `true`; —; —; `axis[identification.name] = x` and `axis[tickLabel.show] = true [explicit]`;
- `position` — `<STRING>`; —; Yes; `outside`; `<enum:[outside:"Outside", inside:"Inside"]>`; —; `axis[identification.name] = x` and `axis[tickLabel.show] = true [explicit]`;
- `fontFamily` — `<STRING>`; —; No; —; `<enum:[arial:"Arial", arialBlack:"Arial Black", bookman:"Bookman", comicSansMs:"Comic Sans MS", courier:"Courier", courierNew:"Courier New", garamond:"Garamond", georgia:"Georgia", helvetica:"Helvetica", impact:"Impact", palatino:"Palatino", times:"Times", timesNewRoman:"Times New Roman", trebuchetMs:"Trebuchet MS", verdana:"Verdana"]>`; —; `axis[tickLabel.show] = true [explicit]` and (`axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`);
- `fontStyle` — `<STRING>`; —; No; —; `<enum:[normal:"Normal", italic:"Italic", oblique:"Oblique"]>`; —; `axis[tickLabel.show] = true [explicit]` and (`axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`);
- `fontSize` — `<STRING>`; —; No; —; `<enum:[8:"8", 10:"10", 12:"12", 14:"14", 16:"16", 18:"18", 20:"20", 22:"22"]>`; —; `axis[tickLabel.show] = true [explicit]` and (`axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`);
- `fontColor` — `<STRING>`; —; No; —; —; maxLength=255; `axis[tickLabel.show] = true [explicit]` and (`axis[identification.name] = x` or `axis[identification.name] = y` or `axis[identification.name] = y2`);

### dualYAxes

- `show` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", true:"Yes", false:"No"]>`; —; `axis[identification.name] = y2`;
- `splitterPosition` — `<NUMBER>`; —; No; —; —; —; `axis[identification.name] = y2` and `axis[dualYAxes.show] != false [explicit]`;

### advanced

- `staticId` — `<STRING>`; Enter a unique Static ID for the chart axis. The Static ID can be useful when developing custom JavaScript behavior for the chart axis or to refer it in application export files. Be cautious when changing it after creation.; No; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
