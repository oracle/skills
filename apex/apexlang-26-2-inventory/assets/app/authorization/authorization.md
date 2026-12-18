# authorization

- componentType: `authorization`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/authorizations.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter an unique name that identifies this authorization scheme.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[existsSqlQuery:"Exists SQL Query", existsSqlQuery:"Exists SQL Query", isInRoleOrGroup:"Is In Role or Group", isInRoleOrGroup:"Is In Role or Group", isNotInRoleOrGroup:"Is Not In Role or Group", isNotInRoleOrGroup:"Is Not In Role or Group", itemEqualsValue:"Item equals Value", itemEqualsValue:"Item equals Value", itemIsNotNull:"Item is NOT NULL", itemIsNotNull:"Item is NOT NULL", itemIsNull:"Item is NULL", itemIsNull:"Item is NULL", itemNotEqualsValue:"Item does NOT equal Value", itemNotEqualsValue:"Item does NOT equal Value", notExistsSqlQuery:"NOT Exists SQL Query", notExistsSqlQuery:"NOT Exists SQL Query", plSqlFunctionBody:"PL/SQL Function Returning Boolean", plSqlFunctionBody:"PL/SQL Function Returning Boolean", preferenceEqualsValue:"Preference equals Value", preferenceEqualsValue:"Preference equals Value", preferenceNotEqualsValue:"Preference does NOT equal Value", preferenceNotEqualsValue:"Preference does NOT equal Value"]>`; —; —;

### error

- `errorMessage` — `<STRING>`; This is the error text that displays when this authorization scheme is applied to a application or page. If the authorization scheme fails (that is, the current user fails the security check) then this text displays.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `evaluationType` — `<STRING>`; —; Yes; `perPageView`; `<enum:[perSession:"Once per Session", perPageView:"Once per Page View", perComponent:"Once per Component", always:"Always (No Caching)"]>`; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### subscription

- `master` — `<@authorization>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
