# emailTemplate

- componentType: `emailTemplate`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/email-templates/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `emailSubject` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### htmlFormat

- `header` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;
- `body` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html; —;
- `footer` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### plainTextFormat

- `content` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### advanced

- `staticId` — `<STRING>`; This identifier is used in the APEX_MAIL API call to reference this template.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `versionNumber` — `<STRING>`; —; No; —; `<enum:[1:"1", 2:"2"]>`; deprecatedValues=1; —;
- `htmlTemplate` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### subscription

- `master` — `<@emailTemplate>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
