# plugin-variants/plSqlFunctionBody

- componentType: `authorization`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter an unique name that identifies this authorization scheme.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[plSqlFunctionBody:"PL/SQL Function Returning Boolean"]>`; —; —;

### settings

- `plsqlFunctionBody` — `<STRING>`; A PL/SQL function body that returns true or false. A false value causes the authorization scheme to fail. A true value causes it to pass.  Example:  return to_char(sysdate,'hh24') between '08' and '17'\; ; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; —;

### error

- `errorMessage` — `<STRING>`; This is the error text that displays when this authorization scheme is applied to a application or page. If the authorization scheme fails (that is, the current user fails the security check) then this text displays.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `evaluationType` — `<STRING>`; —; Yes; `perPageView`; `<enum:[perSession:"Once per Session", perPageView:"Once per Page View", perComponent:"Once per Component", always:"Always (No Caching)"]>`; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### subscription

- `master` — `<@authorization>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
