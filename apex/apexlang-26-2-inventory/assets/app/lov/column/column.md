# column

- componentType: `column`
- identifierRequired: true
- identifierProperty: `columnName`
- appliesWhen: `lov[source.location] = localDatabase` or `lov[source.location] = restEnabledSql` or `lov[source.location] = jsonDualityView` or `lov[source.location] = jsonSource` or `lov[source.location] = restSource` or `lov[source.location] = sampleData`

## Properties

### identification (direct group)

- `columnName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=128; —;
- `show` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### heading

- `heading` — `<STRING>`; —; No; —; —; maxLength=4000; —;

### layout

- `sequence` — `<NUMBER>`; Enter the display sequence for this column. The sequence setting determines where this column is displayed in relation to other columns within the list of values. Note: If two columns, within the same list of values, have the same sequence value then they may be displayed in a different order when the application is exported and imported into another environment, such as a test or production environment. To ensure consistency, Oracle recommends you specify unique sequence numbers for every item, or at least for those within the same list of values.; Yes; —; —; —; —;

### source

- `dataType` — `<STRING>`; —; Yes; —; `<enum:[varchar2:"VARCHAR2", number:"NUMBER", date:"DATE", timestamp:"TIMESTAMP", timestampWithTimeZone:"TIMESTAMP WITH TIME ZONE", timestampWithLocalTimeZone:"TIMESTAMP WITH LOCAL TIME ZONE", intervalYearToMonth:"INTERVAL YEAR TO MONTH", intervalDayToSecond:"INTERVAL DAY TO SECOND", clob:"CLOB", blob:"BLOB", boolean:"BOOLEAN", rowid:"ROWID", bfile:"BFILE", sdoGeometry:"SDO_GEOMETRY"]>`; maxLength=128; —;

### appearance

- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; `column[source.dataType] = date` or `column[source.dataType] = timestamp` or `column[source.dataType] = timestampWithTimeZone` or `column[source.dataType] = timestampWithLocalTimeZone` or `column[source.dataType] = number` or `column[source.dataType] != date` and `column[source.dataType] != timestamp` and `column[source.dataType] != timestampWithTimeZone` and `column[source.dataType] != timestampWithLocalTimeZone` and `column[source.dataType] != number`;

### advanced

- `searchable` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
