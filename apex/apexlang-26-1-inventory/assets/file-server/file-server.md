# fileServer

- componentType: `fileServer`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `workspace-components/file-servers/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### endpointUrl

- `url` — `<STRING>`; —; Yes; —; —; maxLength=4000; —;

### authentication

- `credentials` — `<@webCredential>`; —; No; —; —; lovType=COMPONENT; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `promptOnInstall` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `httpsHostName` — `<STRING>`; —; No; —; —; maxLength=500; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
