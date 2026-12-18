# plugin-variants/oracleAppServerSSO

- componentType: `authentication`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[oracleAppServerSSO:"Oracle Application Server Single Sign-On"]>`; —; —;

### settings

- `partnerAppName` — `<STRING>`; If you authenticate with Oracle Application Server Single Sign-On and your application is a registered partner application with SSO, then enter exactly the same name you used when registering the partner application with SSO.   If you are relying on &PRODUCT_NAME. to be the registered partner application, then leave this field blank. ; No; —; —; maxLength=255; —;
- `ssoServerLogoutUrl` — `<STRING>`; Enter the logout path of the Single Sign-On Server, for example https://login.example.com/sso/logout. On logout of your application, &PRODUCT_NAME. will use this value, concatenate '?p_done_url=' and the application's login url, and use the resulting URL to log out of Single Sign-On before redirecting back to your application.; No; —; —; maxLength=4000; —;

### source

- `plsqlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql; —;

### sessionNotValid

- `verifyFunctionName` — `<STRING>`; —; No; —; —; maxLength=255; —;

### loginProcessing

- `preAuthenticationProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `postAuthenticationProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `switchInSession` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### postLogout

- `redirectTo` — `<STRING>`; —; Yes; `homePage`; `<enum:[homePage:"Home Page", url:"URL"]>`; —; —;
- `url` — `<STRING>`; —; Yes; —; —; maxLength=4000; `authentication[postLogout.redirectTo] = url [explicit]`;

### sessionSharing

- `type` — `<STRING>`; —; Yes; `app`; `<enum:[app:"Application (No Sharing)", workspaceSharing:"Workspace Sharing", custom:"Custom"]>`; —; —;
- `cookieName` — `<STRING>`; —; No; —; —; maxLength=255; `authentication[sessionSharing.type] = custom [explicit]`;
- `cookiePath` — `<STRING>`; —; No; —; —; maxLength=255; `authentication[sessionSharing.type] = custom [explicit]`;
- `cookieDomain` — `<STRING>`; —; No; —; —; maxLength=255; `authentication[sessionSharing.type] = custom [explicit]`;
- `secure` — `<BOOLEAN>`; —; Yes; `false`; —; —; `authentication[sessionSharing.type] = custom [explicit]`;

### realAppSecurity

- `rasMode` — `<STRING>`; —; Yes; `disabled`; `<enum:[disabled:"Disabled", externalUsers:"External Users", internalUsers:"Internal Users"]>`; —; —;
- `dynamicRoles` — `<STRING>`; —; No; —; —; maxLength=4000; `authentication[realAppSecurity.rasMode] = externalUsers [explicit]` or `authentication[realAppSecurity.rasMode] = internalUsers [explicit]`;
- `namespaces` — `<STRING>`; —; No; —; —; maxLength=4000; `authentication[realAppSecurity.rasMode] = externalUsers [explicit]` or `authentication[realAppSecurity.rasMode] = internalUsers [explicit]`;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### subscription

- `master` — `<@authentication>`; —; No; —; `<enum:[@/8842.261/builder-extension-sign-in]>`; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### sessionNotValid

- `redirectTo` — `<STRING>`; —; Yes; `loginPage`; `<enum:[loginPage:"Login Page", builtInLoginPage:"Built-In Login Page", url:"URL"]>`; —; `authentication[identification.type] satisfies: Has Session not Valid Attribute`;
- `invalidSessionUrl` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `authentication[identification.type] satisfies: Has Session not Valid Attribute` and `authentication[sessionNotValid.redirectTo] = url [explicit]`;
