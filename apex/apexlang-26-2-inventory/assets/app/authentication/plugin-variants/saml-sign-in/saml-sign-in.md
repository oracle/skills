# plugin-variants/samlSignIn

- componentType: `authentication`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name used by application developers to reference this authentication scheme.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[samlSignIn:"SAML Sign-In"]>`; —; —;

### settings

- `useSamlAttrsOf` — `<STRING>`; Specify whether to use an instance-level or application specific SAML configuration.; No; `instance`; `<enum:[instance:"Instance", application:"Application"]>`; maxLength=4000, deprecatedValues=application; —;
- `identityProviderSingleSignOnUrl` — `<STRING>`; Select the identity provider's Single Sign-On POST URL.; Yes; —; —; maxLength=4000; `authentication[settings.useSamlAttrsOf] = application [explicit]`;
- `identityProviderSingleSignOutUrl` — `<STRING>`; Select the identity provider's Single Sign-Out POST URL. If empty, the Single Sign-On URL will be used.; No; —; —; maxLength=4000; `authentication[settings.useSamlAttrsOf] = application [explicit]`;
- `identityProviderIssuer` — `<STRING>`; Select the identity provider's "Issuer" value. &PRODUCT_NAME. will verify this value in messages from the identity provider.; Yes; —; —; maxLength=4000; `authentication[settings.useSamlAttrsOf] = application [explicit]`;
- `usernameAttr` — `<STRING>`; The SAML attribute which contains the username. Defaults to the value of the "Assertion/Subject/NameID" node.; No; —; —; maxLength=4000; `authentication[settings.useSamlAttrsOf] = application [explicit]`;
- `identityProviderSigningCertificate` — `<STRING>`; Enter the certificate that the identity provider uses to sign messages. &PRODUCT_NAME. uses this certificate to verify response messages from the identity provider. While this attribute is optional, it is recommended to verify responses for security reasons.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `authentication[settings.useSamlAttrsOf] = application [explicit]`;
- `credentialStoreForSigningRequests` — `<@webCredential>`; Select the credential store which contains public certificate and private key used to sign messages to the identity provider. You need to register the certificate at the identity provider. &PRODUCT_NAME. uses the private key to sign requests. While this attribute is optional, it is recommended to sign requests for security reasons.; No; —; —; lovType=COMPONENT; `authentication[settings.useSamlAttrsOf] = application [explicit]`;
- `convertUsernameToUpperCase` — `<BOOLEAN>`; Select "Yes" to automatically convert the username value to upper case. Select "No" to keep the original username value supplied by the authentication provider. Oracle recommends setting this attribute to "Yes" if your application uses the native Application Access Control shared component.; Yes; `true`; —; —; —;

### source

- `plsqlCode` — `<STRING>`; Enter a PL/SQL anonymous block of code that contains functions and procedures for verifying if the session is valid, pre- and post-authentication and (optionally) other authentication entry points. For performance reasons, you can store this code in a PL/SQL package in the database.; No; —; —; multiline, fenceLanguage=plsql; —;

### sessionNotValid

- `verifyFunctionName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `redirectTo` — `<STRING>`; —; Yes; `loginPage`; `<enum:[loginPage:"Login Page", builtInLoginPage:"Built-In Login Page", url:"URL"]>`; —; `authentication[identification.type] = samlSignIn`;
- `invalidSessionUrl` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=275], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `authentication[identification.type] = samlSignIn` and `authentication[sessionNotValid.redirectTo] = url [explicit]`;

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
