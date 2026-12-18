# printServer

- componentType: `printServer`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `workspace-components/print-servers/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; `oracleBiPublisher`; `<enum:[oracleBiPublisher:"Oracle BI Publisher", apacheFop:"Apache FOP", apexOfficePrint:"APEX Office Print", documentGenerator:"Oracle Document Generator Pre-built Function"]>`; deprecatedValues=apacheFop; —;

### endpointUrl

- `url` — `<STRING>`; —; Yes; —; —; maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `promptOnInstall` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `httpsHostName` — `<STRING>`; —; No; —; —; maxLength=500; —;
- `serverTimeout` — `<INTEGER>`; —; Yes; `300`; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
