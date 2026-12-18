# shortcut

- componentType: `shortcut`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/shortcuts.apx`

## Properties

### identification (direct group)

- `staticId` — `<STRING>`; The shortcut name identifies the shortcut and is the name that the shortcut is referenced using.  To reference a shortcut use the "SHORTCUT_STATIC_ID" syntax wherever a shortcut is permitted  The name will automatically be converted into all uppercase.  All references to shortcuts must be in upper case.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### source

- `type` — `<STRING>`; —; Yes; `htmlText`; `<enum:[functionBody:"Function Body returning VARCHAR2", htmlText:"HTML Text", htmlEscapeSpecialChars:"HTML Text with Escaped Special Chars", image:"Image", jsEscapeSingleQuotes:"Text with JavaScript Escaped Single Quotes", message:"Message", jsMessageEscapeSingleQuotes:"Message with JavaScript Escaped Single Quotes"]>`; deprecatedValues=message, jsMessageEscapeSingleQuotes; —;
- `htmlCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html; `shortcut[source.type] = htmlText [explicit]` or `shortcut[source.type] = htmlEscapeSpecialChars [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `shortcut[source.type] = functionBody [explicit]`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `shortcut[source.type] = functionBody [explicit]` and `shortcut[source.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `shortcut[source.type] = functionBody [explicit]` and `shortcut[source.language] = javaScript-mle [explicit]`;
- `text` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none; `shortcut[source.type] = jsEscapeSingleQuotes [explicit]`;
- `messageName` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `shortcut[source.type] = message [explicit]` or `shortcut[source.type] = jsMessageEscapeSingleQuotes [explicit]`;
- `imageUrl` — `<STRING>`; —; Yes; —; —; maxLength=255; `shortcut[source.type] = image [explicit]`;

### error

- `errorMessage` — `<STRING>`; If an error should occur during the processing of a shortcut then the following text is displayed.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### subscription

- `master` — `<@shortcut>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
