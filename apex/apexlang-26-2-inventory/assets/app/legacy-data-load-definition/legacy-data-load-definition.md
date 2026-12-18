# legacyDataLoadDefinition

- componentType: `legacyDataLoadDefinition`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/legacy-data-load-definitions/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### target

- `tableOwner` — `<STRING>`; —; No; —; —; —; —;
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; —;

### uniqueKeys

- `uniqueColumn1` — `<STRING>`; —; Yes; —; —; —; —;
- `isUk1CaseSensitive` — `<BOOLEAN>`; —; Yes; `false`; —; —; `legacyDataLoadDefinition[uniqueKeys.uniqueColumn1] is present`;
- `uniqueColumn2` — `<STRING>`; —; No; —; —; —; `legacyDataLoadDefinition[uniqueKeys.uniqueColumn1] is present`;
- `isUk2CaseSensitive` — `<BOOLEAN>`; —; Yes; `false`; —; —; `legacyDataLoadDefinition[uniqueKeys.uniqueColumn1] is present` and `legacyDataLoadDefinition[uniqueKeys.uniqueColumn2] is present`;
- `uniqueColumn3` — `<STRING>`; —; No; —; —; —; `legacyDataLoadDefinition[uniqueKeys.uniqueColumn1] is present` and `legacyDataLoadDefinition[uniqueKeys.uniqueColumn2] is present`;
- `isUk3CaseSensitive` — `<BOOLEAN>`; —; Yes; `false`; —; —; `legacyDataLoadDefinition[uniqueKeys.uniqueColumn1] is present` and `legacyDataLoadDefinition[uniqueKeys.uniqueColumn2] is present` and `legacyDataLoadDefinition[uniqueKeys.uniqueColumn3] is present`;

### validation

- `skipValidation` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `versionColumn` — `<STRING>`; —; No; —; —; —; `legacyDataLoadDefinition[validation.skipValidation] = false [explicit]`;

### advanced

- `columnAliasesLov` — `<@lov>`; —; No; —; —; lovType=COMPONENT; —;
- `wizardPageIds` — `<STRING>`; —; No; —; —; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### subscription

- `master` — `<@dataLoadDefinition>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
