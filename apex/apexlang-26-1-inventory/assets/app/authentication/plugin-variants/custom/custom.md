# plugin-variants/custom

- componentType: `authentication`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[custom:"Custom"]>`; —; —;

### settings

- `sentryFunctionName` — `<STRING>`; Enter the name of a function that is executed by the &PRODUCT_NAME. engine at the start of any request made to the engine, such as before each page is shown or processed, or an AJAX request is issued.  It can be defined in the authentication's PL/SQL Code, within a package or as a stored function. If this function returns false (indicating perhaps that the user isn't logged in),this marks the session as not valid and the Invalid Session Procedure will be invoked. After that, &PRODUCT_NAME. redirects to the URL defined in 'Session Not Valid > Go To'. If the value of this field is empty, an internal default sentry is called that tries to establish a valid session by comparing the session ID in the URL and the session information in the authentication scheme cookie (with a fall-back to the &PRODUCT_NAME. Builder cookie, if that fails).; No; —; —; maxLength=4000; —;
- `invalidSessionProcedureName` — `<STRING>`; Enter the name of a PL/SQL procedure that gets called if an invalid session has been detected.  It can reference a function of the anonymous PL/SQL code block, a package function or a stand alone function in the database. For example: invalid_session_basic_auth  When referencing a database PL/SQL package or stand alone function, you can use the #OWNER# substitution string to reference the parsing schema of the current application. For example: #OWNER#.invalid_session_basic_auth; No; —; —; maxLength=4000; —;
- `authFunctionName` — `<STRING>`; Specify the name of the function that will verify the user's username and password, after they were entered on a login page. If you enter nothing, you allow any username/password to succeed. The function itself can be defined in the authentication's 'PL/SQL Code' textarea, within a package or as a stored function.  This function must return a boolean to the login procedure that calls it. It has 2 input parameters 'p_username' and 'p_password' that can be used to access the values an end user entered on the login page.; No; —; —; maxLength=4000; —;
- `postLogoutProcedureName` — `<STRING>`; The name of the procedure that gets called after the end user clicked on the logout URL. It can be used for logging. The procedure itself can be defined in the authentication's 'PL/SQL Code' textarea, within a package or as a stored function.; No; —; —; maxLength=4000; —;
- `enableLegacyAuthAttrs` — `<BOOLEAN>`; Additional authentication attributes become visible if this select list is set to "Yes". They are mainly relevant for custom authentications that have been ported from &PRODUCT_NAME. 4.0 and earlier.; Yes; `false`; —; —; —;
- `ssoPartnerAppName` — `<STRING>`; If you authenticate with Oracle Application Server Single Sign-On and your application is a registered partner application with SSO, then enter exactly the same name you used when registering the partner application with SSO.  If you are relying on Oracle APEX to be the registered partner application, then leave this field blank.; No; —; —; maxLength=4000; `authentication[settings.enableLegacyAuthAttrs] = true [explicit]`;
- `ldapHost` — `<STRING>`; The hostname of your LDAP directory server.; No; —; —; maxLength=4000; `authentication[settings.enableLegacyAuthAttrs] = true [explicit]`;
- `ldapPort` — `<INTEGER>`; The port number of your LDAP directory host.; No; —; —; —; `authentication[settings.enableLegacyAuthAttrs] = true [explicit]`;
- `useSsl` — `<STRING>`; Choose whether to use SSL to bind to the LDAP directory. If SSL with Authentication is chosen, a wallet must be configured for the Oracle APEX instance.; Yes; `noSsl`; `<enum:[ssl:"SSL", sslWithAuth:"SSL with Authentication", noSsl:"No SSL"]>`; maxLength=4000; `authentication[settings.enableLegacyAuthAttrs] = true [explicit]`;
- `ldapDnString` — `<STRING>`; Enter the pattern used to construct the fully qualified distinguished name (DN) string to DBMS_LDAP.SIMPLE_BIND_S if using exact DN or the search base if using non-exact DN.  Use %LDAP_USER% as a place-holder for the username.; No; —; —; maxLength=4000; `authentication[settings.enableLegacyAuthAttrs] = true [explicit]`;
- `useExactDn` — `<BOOLEAN>`; Choose whether the LDAP Distinguished Name (DN) String is exact or non-exact. If non-exact, LDAP Distinguished Name (DN) is the search base and you must supply a Search Filter.; Yes; `true`; —; —; `authentication[settings.enableLegacyAuthAttrs] = true [explicit]`;
- `searchFilter` — `<STRING>`; Enter the search filter when not using an exact distinguished name (DN). Use %LDAP_USER% as a place-holder for the username.; No; —; —; maxLength=4000; `authentication[settings.enableLegacyAuthAttrs] = true [explicit]` and `authentication[settings.useExactDn] = false [explicit]`;
- `ldapUsernameEditFunction` — `<STRING>`; You may provide additional code to be executed to transform the username into a format perfectly suited to the LDAP directory entry or LDAP username.; No; —; —; maxLength=4000; `authentication[settings.enableLegacyAuthAttrs] = true [explicit]`;
- `usernameEscaping` — `<STRING>`; Before replacing %LDAP_USER% in the LDAP distinguished name and search string, &PRODUCT_NAME. can automatically escape special characters in the username.; Yes; `standard`; `<enum:[standard:"Standard", onlySpecialChars:"Only special characters", noEscaping:"No Escaping"]>`; maxLength=4000; `authentication[settings.enableLegacyAuthAttrs] = true [explicit]`;

### source

- `plsqlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql; —;

### sessionNotValid

- `verifyFunctionName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `redirectTo` — `<STRING>`; —; Yes; `loginPage`; `<enum:[loginPage:"Login Page", builtInLoginPage:"Built-In Login Page", url:"URL"]>`; —; `authentication[identification.type] = custom`;
- `invalidSessionUrl` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `authentication[identification.type] = custom` and `authentication[sessionNotValid.redirectTo] = url [explicit]`;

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
