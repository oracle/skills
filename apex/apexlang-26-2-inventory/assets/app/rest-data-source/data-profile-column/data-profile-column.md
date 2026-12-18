# dataProfileColumn

- componentType: `dataProfileColumn`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `columnName` — `<STRING>`; Name under which the column is exposed to Oracle APEX components.     If the data profile is part of a Data Load Definition, this name is used to map data profile columns to the target table. For instance, the ENAME data profile column will be loaded to the ENAME column of the target table. If the profile column does not exist in the target table, it will be ignored during data load.; Yes; —; —; maxLength=128; —;

### source

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `type` — `<STRING>`; —; Yes; `data`; `<enum:[data:"Data", lookup:"Lookup", sqlExpression:"SQL Expression", sqlQuery:"SQL Query (return single value)"]>`; —; —;
- `parentColumn` — `<@dataProfileColumn>`; —; No; —; —; lovType=COMPONENT; `dataProfile[dataProfile.format] = json [explicit]`;
- `lineNumber` — `<BOOLEAN>`; —; Yes; `false`; —; —; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;
- `dataType` — `<STRING>`; —; Yes; —; `<enum:[varchar2:"VARCHAR2", number:"NUMBER", date:"DATE", timestamp:"TIMESTAMP", timestampWithLocalTimeZone:"TIMESTAMP WITH LOCAL TIME ZONE", timestampWithTimeZone:"TIMESTAMP WITH TIME ZONE", clob:"CLOB", boolean:"BOOLEAN", blob:"BLOB", geometrySdoGeometry:"Geometry (SDO_GEOMETRY)", array:"Array", jsonDocument:"JSON Document"]>`; —; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;
- `regexPattern` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] = varchar2` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;
- `maxLength` — `<INTEGER>`; —; Yes; `4000`; —; —; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] = varchar2` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;
- `primaryKey` — `<BOOLEAN>`; Determines whether this is a primary key column. A primary key can consist of multiple columns.; Yes; `false`; —; —; —;

### settings

- `filterable` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### parsing

- `selectorType` — `<STRING>`; —; Yes; `name`; `<enum:[name:"Name", sequence:"Sequence", regexp:"Regular Expression"]>`; —; `dataProfileColumn[source.type] = data [explicit]` and `dataProfile[dataProfile.format] = csv [explicit]`;
- `selector` — `<STRING>`; —; Yes; —; —; maxLength=255; `dataProfileColumn[source.type] = data [explicit]` and `dataProfile[dataProfile.format] = csv [explicit]` and (`dataProfileColumn[parsing.selectorType] = name [explicit]` or `dataProfileColumn[parsing.selectorType] = regexp [explicit]`);
- `columnNumber` — `<INTEGER>`; —; Yes; —; —; —; `dataProfileColumn[source.type] = data [explicit]` and `dataProfile[dataProfile.format] = csv [explicit]` and `dataProfileColumn[parsing.selectorType] = sequence [explicit]`;
- `pathExpression` — `<STRING>`; —; Yes; —; —; maxLength=255; `dataProfileColumn[source.type] = data [explicit]` and `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.lineNumber] = false` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;
- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) and (`dataProfileColumn[source.dataType] = number` or `dataProfileColumn[source.dataType] = date` or `dataProfileColumn[source.dataType] = timestamp` or `dataProfileColumn[source.dataType] = timestampWithTimeZone` or `dataProfileColumn[source.dataType] = timestampWithLocalTimeZone`) or `?`;
- `hasTimeZone` — `<BOOLEAN>`; —; Yes; `true`; —; —; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) and (`dataProfileColumn[source.dataType] = date` or `dataProfileColumn[source.dataType] = timestamp` or `dataProfileColumn[source.dataType] = timestampWithTimeZone` or `dataProfileColumn[source.dataType] = timestampWithLocalTimeZone`) or `?`;
- `decimalChar` — `<STRING>`; —; No; —; —; maxLength=1; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] = number` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;
- `groupChar` — `<STRING>`; —; No; —; —; maxLength=1; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] = number` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;

### computation

- `sqlExpression` — `<STRING>`; Enter the SQL Expression to compute the value of this column. The SQL expression can reference data profile columns of the Data column type.; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `dataProfileColumn[source.type] = sqlExpression [explicit]`;
- `sqlQuery` — `<STRING>`; Enter the SQL Query to compute the value of this column. The SQL query must return a single value and can reference data profile columns of the Data column type.; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `dataProfileColumn[source.type] = sqlQuery [explicit]`;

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

- `type` — `<STRING>`; —; No; —; `<enum:[leftTrim:"Left Trim", rightTrim:"Right Trim", trim:"Trim", replace:"Replace", lower:"To Lower Case", upper:"To Upper Case", nullIf:"Null If", regexpReplace:"Regular Expression Replace", regexpNullIf:"Regular Expression Null If"]>`; —; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;
- `trimChars` — `<STRING>`; —; No; —; —; maxLength=4000; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) and (`dataProfileColumn[transformation.type] = leftTrim` or `dataProfileColumn[transformation.type] = rightTrim` or `dataProfileColumn[transformation.type] = trim`) or `?`;
- `find` — `<STRING>`; —; Yes; —; —; maxLength=4000; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and `dataProfileColumn[transformation.type] = replace` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;
- `regexp` — `<STRING>`; —; Yes; —; —; maxLength=4000; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) and (`dataProfileColumn[transformation.type] = regexpReplace` or `dataProfileColumn[transformation.type] = regexpNullIf`) or `?`;
- `replaceWith` — `<STRING>`; —; No; —; —; maxLength=4000; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) and (`dataProfileColumn[transformation.type] = replace` or `dataProfileColumn[transformation.type] = regexpReplace`) or `?`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.type] = data [explicit]` and `dataProfileColumn[source.lineNumber] = false` and `dataProfileColumn[source.dataType] != blob` and `dataProfileColumn[source.dataType] != geometrySdoGeometry` and `dataProfileColumn[source.dataType] != array` and `dataProfileColumn[transformation.type] = nullIf` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `sourceDataType` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfileColumn[source.type] = data [explicit]` and `dataProfile[dataProfile.containsSingleRow] = false` and `dataProfileColumn[source.lineNumber] = false` and (`dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`) or `?`;
- `sourceAttributeName` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfileColumn[source.type] = data [explicit]`;
- `additionalInformation` — `<STRING>`; —; No; —; —; maxLength=4000; `dataProfileColumn[source.type] = data [explicit]`;
- `common` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `hidden` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
