# dataProfileColumn

- componentType: `dataProfileColumn`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `columnName` — `<STRING>`; —; Yes; —; —; maxLength=128; —;

### source

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `type` — `<STRING>`; —; Yes; `data`; `<enum:[tableColumn:"Table Column", data:"Data", lookup:"Lookup", sqlExpression:"SQL Expression", sqlQuery:"SQL Query (return single value)"]>`; —; —;
- `parentColumn` — `<@dataProfileColumn>`; —; No; —; —; lovType=COMPONENT; `dataProfile[dataProfile.format] = json [explicit]`;
- `lineNumber` — `<BOOLEAN>`; —; Yes; `false`; —; —; `dataProfileColumn[source.type] = data [explicit]`;
- `dataType` — `<STRING>`; —; Yes; —; `<enum:[varchar2:"VARCHAR2", number:"NUMBER", date:"DATE", timestamp:"TIMESTAMP", timestampWithLocalTimeZone:"TIMESTAMP WITH LOCAL TIME ZONE", timestampWithTimeZone:"TIMESTAMP WITH TIME ZONE", clob:"CLOB", boolean:"BOOLEAN", blob:"BLOB", geometrySdoGeometry:"Geometry (SDO_GEOMETRY)", array:"Array", jsonDocument:"JSON Document"]>`; —; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` or `?`;
- `maxLength` — `<INTEGER>`; —; Yes; `4000`; —; —; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] = varchar2` or `?`;
- `primaryKey` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### parsing

- `selectorType` — `<STRING>`; —; Yes; `name`; `<enum:[name:"Name", sequence:"Sequence", regexp:"Regular Expression"]>`; —; `dataProfileColumn[source.type] = data [explicit]` and (`dataProfile[dataProfile.format] = csv [explicit]` or `dataProfile[dataProfile.format] = xlsx [explicit]`);
- `selector` — `<STRING>`; —; Yes; —; —; maxLength=255; `dataProfileColumn[source.type] = data [explicit]` and (`dataProfile[dataProfile.format] = csv [explicit]` or `dataProfile[dataProfile.format] = xlsx [explicit]`) and (`dataProfileColumn[parsing.selectorType] = name [explicit]` or `dataProfileColumn[parsing.selectorType] = regexp [explicit]`);
- `columnNumber` — `<INTEGER>`; —; Yes; —; —; —; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[parsing.selectorType] = sequence [explicit]` and (`dataProfile[dataProfile.format] = csv [explicit]` or `dataProfile[dataProfile.format] = xlsx [explicit]`);
- `pathExpression` — `<STRING>`; —; Yes; —; —; maxLength=255; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;
- `tableColumn` — `<STRING>`; —; Yes; —; —; maxLength=128; `dataProfile[dataProfile.format] = json [explicit]` and `dataProfileColumn[source.type] = tableColumn [explicit]`;
- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and (`dataProfileColumn[source.dataType] = number` or `dataProfileColumn[source.dataType] = date` or `dataProfileColumn[source.dataType] = timestamp` or `dataProfileColumn[source.dataType] = timestampWithTimeZone` or `dataProfileColumn[source.dataType] = timestampWithLocalTimeZone`) or `?`;
- `hasTimeZone` — `<BOOLEAN>`; —; Yes; `true`; —; —; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and (`dataProfileColumn[source.dataType] = date` or `dataProfileColumn[source.dataType] = timestamp` or `dataProfileColumn[source.dataType] = timestampWithTimeZone` or `dataProfileColumn[source.dataType] = timestampWithLocalTimeZone`) or `?`;
- `decimalChar` — `<STRING>`; —; No; —; —; maxLength=1; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] = number` or `?`;
- `groupChar` — `<STRING>`; —; No; —; —; maxLength=1; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] = number` or `?`;

### computation

- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `dataProfileColumn[source.type] = sqlExpression [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `dataProfileColumn[source.type] = sqlQuery [explicit]`;

### lookup

- `tableOwner` — `<STRING>`; —; No; —; —; —; `dataProfileColumn[source.type] = lookup [explicit]`;
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; `dataProfileColumn[source.type] = lookup [explicit]`;
- `returnColumn` — `<STRING>`; —; Yes; —; —; —; `dataProfileColumn[source.type] = lookup [explicit]`;
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; `dataProfileColumn[source.type] = lookup [explicit]`;
- `tableColumn1` — `<STRING>`; —; Yes; —; —; —; `dataProfileColumn[source.type] = lookup [explicit]`;
- `dataColumn1` — `<STRING>`; —; Yes; —; —; —; `dataProfileColumn[source.type] = lookup [explicit]`;
- `tableColumn2` — `<STRING>`; —; No; —; —; —; `dataProfileColumn[source.type] = lookup [explicit]` and `dataProfileColumn[lookup.tableColumn1] is present`;
- `dataColumn2` — `<STRING>`; —; Yes; —; —; —; `dataProfileColumn[source.type] = lookup [explicit]` and `dataProfileColumn[lookup.tableColumn1] is present` and `dataProfileColumn[lookup.tableColumn2] is present`;
- `tableColumn3` — `<STRING>`; —; No; —; —; —; `dataProfileColumn[source.type] = lookup [explicit]` and `dataProfileColumn[lookup.tableColumn1] is present` and `dataProfileColumn[lookup.tableColumn2] is present`;
- `dataColumn3` — `<STRING>`; —; Yes; —; —; —; `dataProfileColumn[source.type] = lookup [explicit]` and `dataProfileColumn[lookup.tableColumn1] is present` and `dataProfileColumn[lookup.tableColumn2] is present` and `dataProfileColumn[lookup.tableColumn3] is present`;

### transformation

- `type` — `<STRING>`; —; No; —; `<enum:[leftTrim:"Left Trim", rightTrim:"Right Trim", trim:"Trim", replace:"Replace", lower:"To Lower Case", upper:"To Upper Case", nullIf:"Null If", regexpReplace:"Regular Expression Replace", regexpNullIf:"Regular Expression Null If"]>`; —; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` or `?`;
- `trimChars` — `<STRING>`; —; No; —; —; maxLength=4000; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and (`dataProfileColumn[transformation.type] = leftTrim` or `dataProfileColumn[transformation.type] = rightTrim` or `dataProfileColumn[transformation.type] = trim`) or `?`;
- `find` — `<STRING>`; —; Yes; —; —; maxLength=4000; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and `dataProfileColumn[transformation.type] = replace` or `?`;
- `regexp` — `<STRING>`; —; Yes; —; —; maxLength=4000; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and (`dataProfileColumn[transformation.type] = regexpReplace` or `dataProfileColumn[transformation.type] = regexpNullIf`) or `?`;
- `replaceWith` — `<STRING>`; —; No; —; —; maxLength=4000; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and (`dataProfileColumn[transformation.type] = replace` or `dataProfileColumn[transformation.type] = regexpReplace`) or `?`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and `dataProfileColumn[transformation.type] = nullIf` or `?`;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `sourceDataType` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` or `?`;
- `common` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `hidden` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
