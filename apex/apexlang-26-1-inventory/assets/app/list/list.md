# list

- componentType: `list`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/lists.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### source

- `type` — `<STRING>`; —; Yes; `staticValues`; `<enum:[staticValues:"Static Values", sqlQuery:"SQL Query", functionBody:"Function Body returning SQL Query"]>`; —; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `list[source.type] = sqlQuery [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `list[source.type] = functionBody [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `list[source.type] = functionBody [explicit]` and `list[source.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `list[source.type] = functionBody [explicit]` and `list[source.language] = javaScript-mle [explicit]`;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### subscription

- `master` — `<@list>`; —; No; —; `<enum:[@/8842.261/navigation-bar]>`; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
