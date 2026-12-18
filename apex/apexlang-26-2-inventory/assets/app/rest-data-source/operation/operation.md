# operation

- componentType: `operation`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a name of the REST Operation.; No; —; —; maxLength=255; —;
- `label` — `<STRING>`; Display label for the REST Operation.; No; —; —; maxLength=255; —;

### operation

- `urlPattern` — `<STRING>`; —; Yes; —; —; maxLength=500; —;
- `httpMethod` — `<STRING>`; —; Yes; —; `<enum:[get:"GET", post:"POST", put:"PUT", delete:"DELETE", patch:"PATCH"]>`; —; —;
- `databaseOperation` — `<STRING>`; —; No; —; `<enum:[fetchRows:"Fetch Rows", fetchSingleRow:"Fetch Single Row", insert:"Insert Row", update:"Update Row", delete:"Delete Row"]>`; —; —;

### requestBody

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=32760; `operation[operation.httpMethod] != get`;
- `versionNumber` — `<STRING>`; —; Yes; `2`; `<enum:[1:"1", 2:"2"]>`; —; `operation[operation.httpMethod] != get`;

### dataProfile

- `nestedRows` — `<@dataProfileColumn>`; —; No; —; —; lovType=COMPONENT; —;

### remoteCache

- `caching` — `<STRING>`; Select how the Oracle APEX engine can cache REST Source responses on the server side. If caching can be used, the component will be rendered based on cached results instead of fetching from the REST service again. Only HTTP "GET" or "POST" requests that fetch data will be cached, which will cut down expensive HTTP requests. This feature is unrelated to the browser's caching capabilities.; No; —; `<enum:[allUsers:"For All Users", user:"By User", session:"By Session"]>`; —; (`operation[operation.httpMethod] = get` or `operation[operation.httpMethod] = post`) and (`operation[operation.databaseOperation] = fetchRows` or `operation[operation.databaseOperation] = fetchSingleRow`);
- `timeout` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=255; `operation[remoteCache.caching] is present` and (`operation[operation.httpMethod] = get` or `operation[operation.httpMethod] = post`) and (`operation[operation.databaseOperation] = fetchRows` or `operation[operation.databaseOperation] = fetchSingleRow`);

### advanced

- `fixedPageSize` — `<INTEGER>`; —; No; —; —; —; —;
- `allowFetchingAllRows` — `<BOOLEAN>`; —; Yes; `false`; —; —; `operation[operation.databaseOperation] = fetchRows`;
- `fetchAllRowsTimeout` — `<INTEGER>`; —; No; —; —; —; `operation[operation.databaseOperation] = fetchRows` and `operation[advanced.allowFetchingAllRows] = true [explicit]`;
- `forceRaiseHttp404Error` — `<BOOLEAN>`; —; Yes; `false`; —; —; `operation[operation.databaseOperation] = fetchRows`;
- `staticId` — `<STRING>`; —; No; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
