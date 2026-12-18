# plugin-variants/ldapDirectory

- componentType: `authentication`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name used by application developers to reference this authentication scheme.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[ldapDirectory:"LDAP Directory"]>`; —; —;

### settings

- `host` — `<STRING>`; The hostname of your LDAP directory server.; Yes; —; —; maxLength=255; —;
- `port` — `<INTEGER>`; The port number of your LDAP directory host. The default is 389.; No; —; —; —; —;
- `useSsl` — `<STRING>`; Choose whether to use SSL to bind to the LDAP directory. If SSL with Authentication is chosen, a wallet must be configured for the &PRODUCT_NAME. instance.; Yes; `noSsl`; `<enum:[ssl:"SSL", sslWithAuth:"SSL with Authentication", noSsl:"No SSL"]>`; maxLength=4000; —;
- `dnString` — `<STRING>`; Enter the pattern used to construct the fully qualified distinguished name (DN) string to DBMS_LDAP.SIMPLE_BIND_S if using exact DN or the search base if using non-exact DN. Use %LDAP_USER% as a placeholder for the username.  For example:  Exact DN   cn=%LDAP_USER%,l=amer,dc=yourdomain,dc=com   Non-Exact DN (Search Base)   dc=yourdomain,dc=com ; Yes; —; —; maxLength=4000; —;
- `useExactDn` — `<BOOLEAN>`; Choose whether the LDAP Distinguished Name (DN) String is exact or non-exact. If non-exact, LDAP Distinguished Name (DN) is the search base and you must supply a Search Filter.; Yes; `true`; —; —; —;
- `searchFilter` — `<STRING>`; Enter the search filter when not using an exact distinguished name (DN). Use %LDAP_USER% as a place-holder for the username. For example:  cn=%LDAP_USER%; Yes; —; —; maxLength=4000; `authentication[settings.useExactDn] = false [explicit]`;
- `ldapUsernameEditFunction` — `<STRING>`;  You may provide additional code to be executed to transform the username into a format perfectly suited to the LDAP directory entry or LDAP username. The bind variable :USERNAME contains the name the end user specified. For example, the following code calls a function which replaces all "."'s with "_"'s in the DN string:   return apex_custom_auth.ldap_dnprep(p_username => :USERNAME)\;   &PRODUCT_NAME. will escape the returned username based on the authentication attribute Username Escaping.; No; —; —; multiline, fenceLanguage=plsql, maxLength=4000; —;
- `usernameEscaping` — `<STRING>`; Before replacing %LDAP_USER% in the LDAP distinguished name and search string, &PRODUCT_NAME. can automatically escape special characters in the username.  The possible rules for escaping are:  Standard: Escape special characters based on RFC 4514 (for distinguished names) and RFC 4515 (for search strings). Additionally, escape unicode characters. This is the most secure setting, but may cause problems with some LDAP servers. Only special characters: Escape special characters based on RFC 4514 (for distinguished names) and RFC 4515 (for search strings). Do not escape unicode characters. No escaping: Do not escape any characters. This setting is potentially insecure, unless a Username Edit Function is employed that already escapes the username (for example with apex_escape.ldap_dn or apex_escape.ldap_search_filter). ; Yes; `standard`; `<enum:[standard:"Standard", onlySpecialChars:"Only special characters", noEscaping:"No Escaping"]>`; maxLength=4000; —;

### source

- `plsqlCode` — `<STRING>`; Enter a PL/SQL anonymous block of code that contains functions and procedures for verifying if the session is valid, pre- and post-authentication and (optionally) other authentication entry points. For performance reasons, you can store this code in a PL/SQL package in the database.; No; —; —; multiline, fenceLanguage=plsql; —;

### sessionNotValid

- `verifyFunctionName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `redirectTo` — `<STRING>`; —; Yes; `loginPage`; `<enum:[loginPage:"Login Page", builtInLoginPage:"Built-In Login Page", url:"URL"]>`; —; `authentication[identification.type] = ldapDirectory`;
- `invalidSessionUrl` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=275], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `authentication[identification.type] = ldapDirectory` and `authentication[sessionNotValid.redirectTo] = url [explicit]`;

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

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### help

- `helpText` — `<STRING>`; Text displayed in a help popup window, available on the login page. This should offer guidance and links to resources to assist users of the Oracle APEX built-in login page, specific to the type of authentication your application is using (Open Door, Oracle APEX account, or LDAP).; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### subscription

- `master` — `<@authentication>`; —; No; —; `<enum:[@/8842.262/builder-extension-sign-in]>`; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
