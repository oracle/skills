# jsonSource

- componentType: `jsonSource`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/json-collection-sources/<filename>.apx`

## Properties

### dataProfile

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `format` — `<STRING>`; —; Yes; `json`; `<enum:[csv:"CSV", json:"JSON", xlsx:"XLSX", xml:"XML"]>`; —; —;
- `rowSelector` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`;
- `useRawSelectors` — `<BOOLEAN>`; —; Yes; `false`; —; —; `dataProfile[dataProfile.format] = json [explicit]`;
- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### identification (direct group)

- `name` — `<STRING>`; Enter a name of the JSON Source.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[tableWithJsonColumn:"Table with JSON column", jsonCollectionTable:"JSON Collection Table"]>`; —; —;

### source

- `location` — `<STRING>`; —; Yes; —; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL"]>`; —; —;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `jsonSource[source.location] = restEnabledSql`;
- `tableOwner` — `<STRING>`; Select the schema that owns the data source.; No; —; —; —; —;
- `tableName` — `<STRING>`; Enter the case-sensitive table name. You can type in the name or pick from the list.; Yes; —; —; maxLength=128; —;
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; —;

### advanced

- `xmlNamespaces` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `dataProfile[dataProfile.format] = xml [explicit]`;
- `csvSeparator` — `<STRING>`; —; No; —; —; maxLength=5; `dataProfile[dataProfile.format] = csv [explicit]`;
- `csvEnclosedBy` — `<STRING>`; —; No; —; —; maxLength=1; `dataProfile[dataProfile.format] = csv [explicit]`;
- `defaultXlsxSheetName` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfile[dataProfile.format] = xlsx [explicit]`;
- `skipRows` — `<NUMBER>`; —; No; —; —; —; `dataProfile[dataProfile.format] = csv [explicit]` or `dataProfile[dataProfile.format] = xlsx [explicit]`;
- `staticId` — `<STRING>`; Use the Static ID to reference the JSON Source in API Calls.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `firstLineContainsHeaders` — `<BOOLEAN>`; —; Yes; `true`; —; —; `dataProfile[dataProfile.format] = csv [explicit]` or `dataProfile[dataProfile.format] = xlsx [explicit]`;

### remoteCache

- `caching` — `<STRING>`; —; No; —; `<enum:[allUsers:"For All Users", user:"By User", session:"By Session"]>`; —; `jsonSource[source.location] = restEnabledSql`;
- `timeout` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=255; `jsonSource[source.location] = restEnabledSql` and `jsonSource[remoteCache.caching] is present`;

### subscription

- `master` — `<@jsonSource>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
