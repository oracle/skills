# authentication

- componentType: `authentication`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/authentications.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[custom:"Custom", custom:"Custom", databaseAccounts:"Database Accounts", databaseAccounts:"Database Accounts", httpHeaderVariable:"HTTP Header Variable", httpHeaderVariable:"HTTP Header Variable", internalAppExtension:"Internal Application Extension", internalAppExtension:"Internal Application Extension", ldapDirectory:"LDAP Directory", ldapDirectory:"LDAP Directory", noAuth:"No Authentication", noAuth:"No Authentication", openDoorCredentials:"Open Door Credentials", openDoorCredentials:"Open Door Credentials", oracleApexAccounts:"Oracle APEX Accounts", oracleApexAccounts:"Oracle APEX Accounts", oracleAppServerSSO:"Oracle Application Server Single Sign-On", oracleAppServerSSO:"Oracle Application Server Single Sign-On", samlSignIn:"SAML Sign-In", samlSignIn:"SAML Sign-In", socialSignIn:"Social Sign-In", socialSignIn:"Social Sign-In"]>`; —; —;

### source

- `plsqlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql; —;

### sessionNotValid

- `verifyFunctionName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `redirectTo` — `<STRING>`; —; Yes; `loginPage`; `<enum:[loginPage:"Login Page", builtInLoginPage:"Built-In Login Page", url:"URL"]>`; —; (`authentication[identification.type] in [custom, databaseAccounts, ldapDirectory, oracleApexAccounts, samlSignIn, socialSignIn]` or `authentication[identification.type] satisfies: Has Session not Valid Attribute`);
- `invalidSessionUrl` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; (`authentication[identification.type] in [custom, databaseAccounts, ldapDirectory, oracleApexAccounts, samlSignIn, socialSignIn]` or `authentication[identification.type] satisfies: Has Session not Valid Attribute`) and `authentication[sessionNotValid.redirectTo] = url [explicit]`;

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
