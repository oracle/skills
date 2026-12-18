# jsonDualityView

- componentType: `jsonDualityView`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/duality-view-sources.apx`

## Properties

### dataProfile

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `format` — `<STRING>`; —; Yes; `json`; `<enum:[csv:"CSV", json:"JSON", xlsx:"XLSX", xml:"XML"]>`; —; —;
- `rowSelector` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfile[dataProfile.format] = json [explicit]` or `dataProfile[dataProfile.format] = xml [explicit]`;
- `useRawSelectors` — `<BOOLEAN>`; —; Yes; `false`; —; —; `dataProfile[dataProfile.format] = json [explicit]`;
- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### source

- `location` — `<STRING>`; —; Yes; —; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL"]>`; —; —;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `jsonDualityView[source.location] = restEnabledSql`;
- `tableOwner` — `<STRING>`; —; No; —; —; —; —;
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; —;

### advanced

- `xmlNamespaces` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `dataProfile[dataProfile.format] = xml [explicit]`;
- `csvSeparator` — `<STRING>`; —; No; —; —; maxLength=5; `dataProfile[dataProfile.format] = csv [explicit]`;
- `csvEnclosedBy` — `<STRING>`; —; No; —; —; maxLength=1; `dataProfile[dataProfile.format] = csv [explicit]`;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `defaultXlsxSheetName` — `<STRING>`; —; No; —; —; maxLength=255; `dataProfile[dataProfile.format] = xlsx [explicit]`;
- `skipRows` — `<NUMBER>`; —; No; —; —; —; `dataProfile[dataProfile.format] = csv [explicit]` or `dataProfile[dataProfile.format] = xlsx [explicit]`;
- `firstLineContainsHeaders` — `<BOOLEAN>`; —; Yes; `true`; —; —; `dataProfile[dataProfile.format] = csv [explicit]` or `dataProfile[dataProfile.format] = xlsx [explicit]`;

### remoteCache

- `caching` — `<STRING>`; —; No; —; `<enum:[allUsers:"For All Users", user:"By User", session:"By Session"]>`; —; `jsonDualityView[source.location] = restEnabledSql`;
- `timeout` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=255; `jsonDualityView[source.location] = restEnabledSql` and `jsonDualityView[remoteCache.caching] is present`;

### subscription

- `master` — `<@jsonDualityView>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
