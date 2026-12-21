# plugin-variants/preferenceNotEqualsValue

- componentType: `authorization`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[preferenceNotEqualsValue:"Preference does NOT equal Value"]>`; —; —;

### settings

- `preferenceName` — `<STRING>`; The authorization succeeds if this preference's value is different to the value in the field below and fails if they are equal; Yes; —; —; maxLength=4000; —;
- `value` — `<STRING>`; see above; Yes; —; —; maxLength=4000; —;

### error

- `errorMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `evaluationType` — `<STRING>`; —; Yes; `perPageView`; `<enum:[perSession:"Once per Session", perPageView:"Once per Page View", perComponent:"Once per Component", always:"Always (No Caching)"]>`; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### subscription

- `master` — `<@authorization>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
