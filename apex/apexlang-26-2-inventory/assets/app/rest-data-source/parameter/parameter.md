# parameter

- componentType: `parameter`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `operation` — `<@operation>`; —; No; —; —; lovType=COMPONENT; —;

### parameter

- `type` — `<STRING>`; —; Yes; `urlPattern`; `<enum:[urlPattern:"URL Pattern", urlQueryString:"URL Query String", httpHeader:"HTTP Header", dataProfileColumn:"Data Profile Column", requestOrResponseBody:"Request or Response Body", httpStatusCode:"HTTP Status Code", httpReasonPhrase:"HTTP Reason Phrase", httpCookie:"HTTP Cookie"]>`; —; —;
- `dataType` — `<STRING>`; —; Yes; `string`; `<enum:[string:"String", numeric:"Numeric", date:"Date", timestamp:"Timestamp", timestampWithTimeZone:"Timestamp with Time Zone", boolean:"Boolean", binary:"Binary"]>`; —; `parameter[parameter.type] = httpHeader [explicit]` or `parameter[parameter.type] = httpCookie [explicit]` or `parameter[parameter.type] = urlPattern [explicit]` or `parameter[parameter.type] = urlQueryString [explicit]` or `parameter[parameter.type] = requestOrResponseBody [explicit]`;
- `direction` — `<STRING>`; —; Yes; `in`; `<enum:[in:"In", out:"Out", inOut:"In/Out"]>`; —; —;
- `omitWhenValueIsEmpty` — `<BOOLEAN>`; —; Yes; `false`; —; —; `parameter[parameter.direction] != out` and `parameter[value.static] = false [explicit]` and (`parameter[parameter.type] = httpHeader [explicit]` or `parameter[parameter.type] = httpCookie [explicit]` or `parameter[parameter.type] = urlQueryString [explicit]`);

### value

- `formatMask` — `<STRING>`; —; No; —; —; maxLength=255; (`parameter[parameter.type] = httpHeader [explicit]` or `parameter[parameter.type] = httpCookie [explicit]` or `parameter[parameter.type] = urlPattern [explicit]` or `parameter[parameter.type] = urlQueryString [explicit]` or `parameter[parameter.type] = requestOrResponseBody [explicit]`) and (`parameter[parameter.dataType] = boolean [explicit]` or `parameter[parameter.dataType] = numeric [explicit]` or `parameter[parameter.dataType] = date [explicit]` or `parameter[parameter.dataType] = timestamp [explicit]` or `parameter[parameter.dataType] = timestampWithTimeZone [explicit]`);
- `static` — `<BOOLEAN>`; —; Yes; `false`; —; —; `parameter[parameter.direction] != out` and (`parameter[parameter.type] = urlPattern [explicit]` or `parameter[parameter.type] = urlQueryString [explicit]` or `parameter[parameter.type] = requestOrResponseBody [explicit]` or `parameter[parameter.type] = httpHeader [explicit]` or `parameter[parameter.type] = httpCookie [explicit]`);
- `defaultValueType` — `<STRING>`; —; Conditional; —; `<enum:[staticValue:"Static Value", item:"Item", sqlQuery:"SQL Query (return single value)", expression:"Expression", functionBody:"Function Body"]>`; metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"1000","hasToExist":true,"type":"EQUALS","value":"Y"}]}; `parameter[parameter.direction] != out [explicit]`;
- `staticValue` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `parameter[parameter.direction] != out [explicit]` and `parameter[value.defaultValueType] = staticValue`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `parameter[parameter.direction] != out [explicit]` and `parameter[value.defaultValueType] = item`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `parameter[parameter.direction] != out [explicit]` and `parameter[value.defaultValueType] = sqlQuery`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `parameter[parameter.direction] != out [explicit]` and `parameter[value.defaultValueType] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `parameter[parameter.direction] != out [explicit]` and `parameter[value.defaultValueType] = functionBody` and `parameter[value.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `parameter[parameter.direction] != out [explicit]` and `parameter[value.defaultValueType] = functionBody` and `parameter[value.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `parameter[parameter.direction] != out [explicit]` and `parameter[value.defaultValueType] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `parameter[parameter.direction] != out [explicit]` and `parameter[value.defaultValueType] = expression` and `parameter[value.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `parameter[parameter.direction] != out [explicit]` and `parameter[value.defaultValueType] = expression` and `parameter[value.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `parameter[parameter.direction] != out [explicit]` and `parameter[value.defaultValueType] = expression` and `parameter[value.language] = javaScript-mle [explicit]`;

### validation

- `required` — `<BOOLEAN>`; —; Yes; `false`; —; —; `parameter[parameter.direction] != out` and `parameter[value.static] = false [explicit]` and (`parameter[parameter.type] = urlPattern [explicit]` or `parameter[parameter.type] = urlQueryString [explicit]` or `parameter[parameter.type] = requestOrResponseBody [explicit]` or `parameter[parameter.type] = httpHeader [explicit]` or `parameter[parameter.type] = httpCookie [explicit]`);
- `regexPattern` — `<STRING>`; —; No; —; —; maxLength=255; `parameter[parameter.dataType] = string [explicit]` and `parameter[parameter.direction] != out` and (`parameter[parameter.type] = httpHeader [explicit]` or `parameter[parameter.type] = httpCookie [explicit]` or `parameter[parameter.type] = urlPattern [explicit]` or `parameter[parameter.type] = urlQueryString [explicit]` or `parameter[parameter.type] = requestOrResponseBody [explicit]`);

### multipleValues

- `multipleValues` — `<BOOLEAN>`; —; Yes; `false`; —; —; `parameter[parameter.type] = urlQueryString [explicit]` and `parameter[parameter.direction] != out` and `parameter[value.static] = false [explicit]` and `parameter[parameter.omitWhenValueIsEmpty] = true [explicit]`;
- `separator` — `<STRING>`; Enter the separator character to use for splitting up the value. If empty, values will be separated by the colon character (":").; No; —; —; maxLength=5, metadataValidation=`{"regExp":"^(?!\\\\$)(?!\\\"$)(?:(?!\\\\005[Cc]|\\\\0022|\").)*$","error":{"en":"Not allowed are \\\", also not in the \\xxxx format."}}`; `parameter[parameter.type] = urlQueryString [explicit]` and `parameter[parameter.direction] != out` and `parameter[value.static] = false [explicit]` and `parameter[parameter.omitWhenValueIsEmpty] = true [explicit]` and `parameter[multipleValues.multipleValues] = true [explicit]`;

### advanced

- `useForRowSearch` — `<BOOLEAN>`; —; Yes; `false`; —; —; `parameter[parameter.direction] != out` and `parameter[value.static] = false [explicit]` and (`parameter[parameter.type] = urlPattern [explicit]` or `parameter[parameter.type] = urlQueryString [explicit]` or `parameter[parameter.type] = requestOrResponseBody [explicit]` or `parameter[parameter.type] = httpHeader [explicit]` or `parameter[parameter.type] = httpCookie [explicit]`);
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
