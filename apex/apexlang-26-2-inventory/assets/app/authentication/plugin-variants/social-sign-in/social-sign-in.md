# plugin-variants/socialSignIn

- componentType: `authentication`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter the name used by application developers to reference this authentication scheme.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[socialSignIn:"Social Sign-In"]>`; —; —;

### settings

- `credentialStore` — `<@webCredential>`; Select the credential store which contains Client ID and Secret for the Authentication Provider.; Yes; —; —; lovType=COMPONENT; —;
- `authProvider` — `<STRING>`; —; Yes; `openidConnect`; `<enum:[openidConnect:"OpenID Connect Provider", genericOauth2Provider:"Generic OAuth2 Provider", google:"Google", facebook:"Facebook"]>`; maxLength=4000; —;
- `discoveryUrl` — `<STRING>`; Enter the OpenID Connect provider's discovery URL.; Yes; —; —; maxLength=4000; `authentication[settings.authProvider] = openidConnect [explicit]`;
- `authorizationEndpointUrl` — `<STRING>`; Enter the OAuth2 provider's authorization endpoint URL.; Yes; —; —; maxLength=4000; `authentication[settings.authProvider] = genericOauth2Provider [explicit]`;
- `tokenEndpointUrl` — `<STRING>`; Enter the OAuth2 provider's token endpoint URL.; Yes; —; —; maxLength=4000; `authentication[settings.authProvider] = genericOauth2Provider [explicit]`;
- `userInfoEndpointUrl` — `<STRING>`; Enter the OAuth2 provider's user info endpoint URL.; No; —; —; maxLength=4000; `authentication[settings.authProvider] = genericOauth2Provider [explicit]`;
- `tokenAuthMethod` — `<STRING>`; Enter how the credential's client ID and client secret should be passed to the server. For Authentication Provider OAuth2, the default value is "Basic Authentication and Client ID in Body". For OpenID Connect, the Discovery URL document drives the default value.; No; —; `<enum:[basic:"Basic Authentication", basicClientIdInBody:"Basic Authentication and Client ID in Body", clientIdClientSecretInBody:"Client ID and Client Secret in Body", clientIdInBody:"Client ID in Body"]>`; maxLength=4000; `authentication[settings.authProvider] = openidConnect [explicit]` or `authentication[settings.authProvider] = genericOauth2Provider [explicit]`;
- `scope` — `<STRING>`;  Enter a comma separated list of permissions to request for the user who is logging in. The acceptable values depend on your authentication provider. For OpenID Connect and Google, Oracle APEX automatically adds the "openid" scope. The authentication provider returns user attributes based on these permissions. You can map the attributes to application items, or use a Post Authentication procedure to process them, using the APEX_JSON.GET_% functions.  OpenID Connect scopes and attributes (also called claims) are listed here: https://openid.net/specs/openid-connect-basic-1_0.html#Scopes ; Yes; `profile`; —; maxLength=4000; —;
- `authUriParams` — `<STRING>`; Enter optional parameters for the authentication URI. Consult the authentication provider's documentation for supported parameters.; No; —; —; maxLength=4000; —;
- `username` — `<STRING>`;  Enter the attribute which contains the username, or free text with one or more attribute substitutions that are enclosed by "#". You can reference the authentication scheme's name with #APEX_AUTH_NAME#. For example, "#email# (#APEX_AUTH_NAME#)" will result in a username that consists of the email address, followed by " (", followed by the authentication scheme name, followed by ")", like "jane.doe@example.com (Google)".  Consult the authentication provider's documentation for supported attributes. Note that you need to set the required Scope, otherwise the authentication provider will not send all attributes. OpenID Connect scopes and attributes (also called claims) are listed here: https://openid.net/specs/openid-connect-basic-1_0.html#Scopes ; Yes; `#sub# (#APEX_AUTH_NAME#)`; —; maxLength=4000; —;
- `convertUsernameToUpperCase` — `<BOOLEAN>`; Select "Yes" to automatically convert the username value to upper case. Select "No" to keep the original username value supplied by the authentication provider. Oracle recommends setting this attribute to "Yes" if your application uses the native Application Access Control shared component.; Yes; `false`; —; —; —;
- `additionalUserAttrs` — `<STRING>`;  Enter a comma separated list of additional user data attributes.  Consult the authentication provider's documentation for supported attributes. Note that you need to set the required Scope, otherwise the authentication provider will not send all attributes. OpenID Connect scopes and attributes (also called claims) are listed here: https://openid.net/specs/openid-connect-basic-1_0.html#Scopes ; No; —; —; maxLength=4000; —;
- `mapAdditionalUserAttrsTo` — `<STRING>`; Provide a comma-separated list of application item names that the Additional User Attributes map to. For example, if you set  Additional User Attributes: email,profile,picture Map Additional User Attributes To: G_EMAIL,G_PROFILE,G_PICTURE  then APEX automatically saves the attribute values in session state for the corresponding items.; No; —; —; maxLength=4000; —;
- `verifyAttrs` — `<BOOLEAN>`;  If enabled, &PRODUCT_NAME. looks for an attribute "#name#_verified" (for example, "email_verified" for Attribute "email"). OpenID defines that the identity provider sends "#name#_verified":false for unverified "email" and "phone_number" attributes. &PRODUCT_NAME. ignores such unverified attributes. This will result in a failed authentication if "#name#" is the Username attribute.  If the identity provider lets attackers enter unverified data that the application uses for authentication, they could impersonate other users in the application. The "Verify Attributes" check prevents this. ; Yes; `true`; —; —; —;

### source

- `plsqlCode` — `<STRING>`; Enter a PL/SQL anonymous block of code that contains functions and procedures for verifying if the session is valid, pre- and post-authentication and (optionally) other authentication entry points. For performance reasons, you can store this code in a PL/SQL package in the database.; No; —; —; multiline, fenceLanguage=plsql; —;

### sessionNotValid

- `verifyFunctionName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `redirectTo` — `<STRING>`; —; Yes; `loginPage`; `<enum:[loginPage:"Login Page", builtInLoginPage:"Built-In Login Page", url:"URL"]>`; —; `authentication[identification.type] = socialSignIn`;
- `invalidSessionUrl` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=275], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `authentication[identification.type] = socialSignIn` and `authentication[sessionNotValid.redirectTo] = url [explicit]`;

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
