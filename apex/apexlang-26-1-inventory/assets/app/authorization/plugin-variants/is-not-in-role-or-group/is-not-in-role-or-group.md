# plugin-variants/isNotInRoleOrGroup

- componentType: `authorization`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### settings

- `type` — `<STRING>`; —; Yes; `applicationRole`; `<enum:[applicationRole:"Application Role", workspaceGroup:"Workspace Group", custom:"Custom"]>`; maxLength=4000; —;
- `names` — `<STRING>`; Enter one or more comma-separated group names. This list displays the roles defined in the application or the groups defined in the workspace. But, it won't display any groups from external identity providers. In such cases, group names must be entered manually.; Yes; —; —; acceptsArray, maxLength=4000; —;

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[isNotInRoleOrGroup:"Is Not In Role or Group"]>`; —; —;

### error

- `errorMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `evaluationType` — `<STRING>`; —; Yes; `perPageView`; `<enum:[perSession:"Once per Session", perPageView:"Once per Page View", perComponent:"Once per Component", always:"Always (No Caching)"]>`; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### subscription

- `master` — `<@authorization>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
