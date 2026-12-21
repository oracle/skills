# webCredential

- componentType: `webCredential`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `workspace-components/credentials/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a descriptive name for the Credentials. This name must be unique within the workspace.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; `basicAuthentication`; `<enum:[basicAuthentication:"Basic Authentication", oauth2ClientCredentialsFlow:"OAuth2 Client Credentials Flow", oci:"Oracle Cloud Infrastructure (OCI)", httpHeader:"HTTP Header", urlQueryString:"URL Query String", keyPair:"Key Pair", certificatePrivateKeyPair:"Certificate/Private Key Pair", oauth2PasswordFlow:"OAuth2 Password Flow", signedUserAssertion:"Signed User Assertion", userAssertionSigningCertificate:"User Assertion Signing Certificate"]>`; —; —;

### authentication

- `databaseCredentialName` — `<STRING>`; —; No; —; —; maxLength=128; `webCredential[identification.type] = basicAuthentication [explicit]` or `webCredential[identification.type] = oauth2ClientCredentialsFlow [explicit]` or `webCredential[identification.type] = signedUserAssertion [explicit]` or `webCredential[identification.type] = oauth2PasswordFlow [explicit]` or `webCredential[identification.type] = oci [explicit]`;
- `instanceLevelDatabaseCredential` — `<BOOLEAN>`; —; Yes; `false`; —; —; `webCredential[authentication.databaseCredentialName] is present` and (`webCredential[identification.type] = basicAuthentication [explicit]` or `webCredential[identification.type] = oauth2ClientCredentialsFlow [explicit]` or `webCredential[identification.type] = signedUserAssertion [explicit]` or `webCredential[identification.type] = oauth2PasswordFlow [explicit]` or `webCredential[identification.type] = oci [explicit]`);
- `oauthScope` — `<STRING>`; —; No; —; —; maxLength=255; `webCredential[identification.type] = oauth2ClientCredentialsFlow [explicit]` or `webCredential[identification.type] = signedUserAssertion [explicit]` or `webCredential[identification.type] = oauth2PasswordFlow [explicit]`;
- `clientIdOrUsername` — `<STRING>`; —; No; —; —; maxLength=4000; `webCredential[authentication.databaseCredentialName] is absent` and (`webCredential[identification.type] = basicAuthentication [explicit]` or `webCredential[identification.type] = oauth2ClientCredentialsFlow [explicit]` or `webCredential[identification.type] = signedUserAssertion [explicit]` or `webCredential[identification.type] = oauth2PasswordFlow [explicit]`);
- `ociUserId` — `<STRING>`; —; No; —; —; —; `webCredential[identification.type] = oci [explicit]`;
- `ociTenancyId` — `<STRING>`; —; No; —; —; maxLength=4000; `webCredential[identification.type] = oci [explicit]`;
- `ociPublicKeyFingerprint` — `<STRING>`; —; No; —; —; maxLength=4000; `webCredential[identification.type] = oci [explicit]`;
- `certificate` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `webCredential[identification.type] = certificatePrivateKeyPair [explicit]` or `webCredential[identification.type] = userAssertionSigningCertificate [explicit]`;
- `publicKey` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `webCredential[identification.type] = keyPair [explicit]`;
- `audienceList` — `<STRING>`; —; No; —; —; —; `webCredential[identification.type] = userAssertionSigningCertificate [explicit]`;
- `certificateAlias` — `<STRING>`; —; No; —; —; —; `webCredential[identification.type] = userAssertionSigningCertificate [explicit]`;
- `credentialName` — `<STRING>`; —; No; —; —; maxLength=4000; `webCredential[identification.type] = httpHeader [explicit]` or `webCredential[identification.type] = urlQueryString [explicit]`;

### advanced

- `validForUrls` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `webCredential[identification.type] != keyPair` and `webCredential[identification.type] != userAssertionSigningCertificate` and `webCredential[authentication.databaseCredentialName] is absent` and (`webCredential[identification.type] = basicAuthentication [explicit]` or `webCredential[identification.type] = oauth2ClientCredentialsFlow [explicit]` or `webCredential[identification.type] = signedUserAssertion [explicit]` or `webCredential[identification.type] = oauth2PasswordFlow [explicit]` or `webCredential[identification.type] = oci [explicit]`);
- `signingCredential` — `<@webCredential>`; —; Yes; —; —; lovType=COMPONENT; `webCredential[identification.type] = signedUserAssertion [explicit]`;
- `usernameExpression` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `webCredential[identification.type] = signedUserAssertion [explicit]`;
- `namedScopes` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=json; `webCredential[identification.type] = oauth2ClientCredentialsFlow [explicit]` or `webCredential[identification.type] = signedUserAssertion [explicit]` or `webCredential[identification.type] = oauth2PasswordFlow [explicit]`;
- `authenticationCredential` — `<@webCredential>`; —; Yes; —; —; lovType=COMPONENT; `webCredential[identification.type] = oauth2PasswordFlow [explicit]`;
- `tokenAuthenticationMethod` — `<STRING>`; —; Yes; `basicAuthentication`; `<enum:[clientIdAndClientSecretInBody:"Client ID and Client Secret in Body", basicAuthentication:"Basic Authentication", basicAuthenticationAndClientIdInBody:"Basic Authentication and Client ID in Body", clientIdInBody:"Client ID in Body"]>`; —; `webCredential[identification.type] = oauth2ClientCredentialsFlow [explicit]` or `webCredential[identification.type] = oauth2PasswordFlow [explicit]`;
- `staticId` — `<STRING>`; Use the Static ID to reference the Credential in API Calls.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `promptOnInstall` — `<BOOLEAN>`; —; Yes; `false`; —; —; `webCredential[authentication.databaseCredentialName] is absent` and (`webCredential[identification.type] = basicAuthentication [explicit]` or `webCredential[identification.type] = oauth2ClientCredentialsFlow [explicit]` or `webCredential[identification.type] = signedUserAssertion [explicit]` or `webCredential[identification.type] = oauth2PasswordFlow [explicit]` or `webCredential[identification.type] = oci [explicit]`);

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
