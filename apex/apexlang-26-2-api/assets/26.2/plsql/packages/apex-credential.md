# APEX_CREDENTIAL

Source: `core/wwv_flow_credential_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_CREDENTIAL_API`.

You can use the `APEX_CREDENTIAL` package to change stored credentials either persistently or for the current Oracle APEX session only.

Full package contracts: [APEX_CREDENTIAL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_CREDENTIAL.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `clear_tokens (procedure)`

```plsql
procedure clear_tokens(
    p_credential_static_id in varchar2);
```

This procedure clears all acquired tokens for the provided credential. Only useful for OAuth based flows.

**Parameters**

- `p_credential_static_id`: Credential static ID.

### `create_credential (procedure)`

```plsql
procedure create_credential (
    p_credential_name           in varchar2,
    p_credential_static_id      in varchar2,
    p_authentication_type       in varchar2,
    p_scope                     in varchar2            default null,
    p_allowed_urls              in wwv_flow_t_varchar2 default null,
    p_prompt_on_install         in boolean             default false,
    p_credential_comment        in varchar2            default null,
    p_db_credential_name        in varchar2            default null,
    p_db_credential_is_instance in boolean             default null,
    p_named_scopes              in varchar2            default null,
    p_referenced_static_id      in varchar2            default null,
    p_oauth_token_request_type  in varchar2            default null );
```

This procedure creates a credential definition.

**Parameters**

- `p_credential_name`: Credential name.
- `p_credential_static_id`: Credential static ID.
- `p_authentication_type`: The authentication type. Supported types: - apex_credential.c_type_basic - apex_credential.c_type_oauth_client_cred - apex_credential.c_type_jwt - apex_credential.c_type_oci - apex_credential.c_type_http_header -…
- `p_scope`: OAuth 2.0 scope to use when making token requests.
- `p_allowed_urls`: List of URLs (as `APEX_T_VARCHAR2`) that these credentials can access.
- `p_db_credential_name`: Name of the database credential to be referenced.
- `p_db_credential_is_instance`: Whether the database credential was made available at the APEX instance level, i.e. to all workspaces. This parameter can only be used when instance credentials are enabled for the APEX instance using the…
- `p_prompt_on_install`: Choose whether prompts for this credential should be displayed when the application is being imported on another Oracle APEX instance.
- `p_credential_comment`: Credential comment.
- `p_referenced_static_id`: Reference to another Credential. Only allowed for authentication type: - apex_credential.c_type_oauth_password, referencing a apex_credential.c_type_basic - apex_credential.c_type_signed_user_assertion, referencing a…
- `p_oauth_token_request_type`: Authenticating method used for making a request to an OAuth2 token url. Supported methods: - c_oauth_token_reqt_body - c_oauth_token_reqt_basic - c_oauth_token_reqt_client_id - c_oauth_token_reqt_basic_clid

### `drop_credential (procedure)`

```plsql
procedure drop_credential (
    p_credential_static_id    in varchar2 );
```

This procedure drops a credential definition.

**Parameters**

- `p_credential_static_id`: The credential static ID.

### `get_credential_details (function)`

```plsql
function get_credential_details(
    p_credential_static_id  in varchar2 )
    return t_credential_details;
```

returns Web Credential details, including the client secret, and tokens. The package, which calls this function must be allowlisted in the credential's "Valid for URLs" attribute using a "plsql://" pseudo-URL in the following form:…

**Parameters**

- `p_credential_static_id`: Credential static ID.

**Returns:** An instance of t_credential_details record, containing credential details.

### `set_allowed_urls (procedure)`

```plsql
procedure set_allowed_urls(
    p_credential_static_id  in varchar2,
    p_allowed_urls          in wwv_flow_t_varchar2,
    p_client_secret         in varchar2 );
```

This procedure sets a list of URLs that can be used for this credential. A credential can be used for a HTTP request if its target URL matches one of the URLS in this list. Matching is done on a starts-with basis. For instance, if "https://www.oracle.com"…

**Parameters**

- `p_credential_static_id`: Credential static ID.
- `p_allowed_urls`: List of allowed URLs (as `APEX_T_VARCHAR2`) that these credentials can access.
- `p_client_secret`: Client Secret - must be passed in to change allowed URLs.

### `set_database_credential (procedure)`

```plsql
procedure set_database_credential(
    p_credential_static_id      in varchar2,
    p_db_credential_name        in varchar2,
    p_db_credential_is_instance in boolean default false );
```

This procedure updates Database Credential properties for a Web Credential. If a Web Credential references a database credential, then it does not store secrets itself - that is done by the database credential. See the documentation for the DBMS_CREDENTIAL…

**Parameters**

- `p_credential_static_id`: The credential static ID.
- `p_db_credential_name`: Name of the database credential to be referenced.
- `p_db_credential_is_instance`: Whether the database credential was made available at the APEX instance level, i.e. to all workspaces. This parameter can only be used when instance credentials are enabled for the APEX instance using the…

### `set_persistent_credentials (procedure)`

```plsql
procedure set_persistent_credentials(
    p_credential_static_id  in varchar2,
    p_client_id             in varchar2,
    p_client_secret         in varchar2,
    p_namespace             in varchar2 default null,
    p_fingerprint           in varchar2 default null );
```

**Parameters**

- `p_credential_static_id`: Credential static ID.
- `p_client_id`: Use Client ID for OAuth Credentials. Use User OCID for OCI Credentials. Use Cerificate for User Assertion Signing Certificate
- `p_client_secret`: Use Client Secret for OAuth Credentials. Use Private Key for OCI Credentials. Use Private Key for User Assertion Signing Certificate
- `p_namespace`: Use the Tenancy OCID for OCI Credentials. Use Audience List for User Assertion Signing Certificate
- `p_fingerprint`: Use the Public Key Fingerprint for OCI Credentials. Use Certificate Alias for User Assertion Signing Certificate

### `set_persistent_credentials (procedure)`

```plsql
procedure set_persistent_credentials(
    p_credential_static_id  in varchar2,
    p_certificate           in varchar2,
    p_private_key           in varchar2,
    p_audience              in varchar2,
    p_key_id                in varchar2 default null );
```

**Parameters**

- `p_credential_static_id`: Credential static ID.
- `p_private_key`: Private key to be used for signing.
- `p_certificate`: Certificate associated with the private key.
- `p_audience`: The audience for which the signed JWT is intended.
- `p_key_id`: Identifier (e.g. Alias) under which the certificate was registered with the Identity Provider. Optional.

### `set_persistent_credentials (procedure)`

```plsql
procedure set_persistent_credentials(
    p_credential_static_id  in varchar2,
    p_username              in varchar2,
    p_password              in varchar2 );
```

**Parameters**

- `p_credential_static_id`: Credential static ID
- `p_username`: Credential user name
- `p_password`: Credential password

### `set_persistent_credentials (procedure)`

```plsql
procedure set_persistent_credentials(
    p_credential_static_id  in varchar2,
    p_key                   in varchar2,
    p_value                 in varchar2 );
```

### `set_persistent_token (procedure)`

```plsql
procedure set_persistent_token(
    p_credential_static_id in varchar2,
    p_token_type           in t_token_type,
    p_token_value          in varchar2,
    p_token_expires        in date,
    p_token_scope          in varchar2 default null );
```

This procedure sets a token into the provided credential persistently, beyond the current APEX session. The token is encrypted for security. Client ID and Client Secret aren't stored in the credential store by this procedure.

**Parameters**

- `p_credential_static_id`: Credential static ID.
- `p_token_type`: One of the constants: - apex_credential.c_token_access - apex_credential.c_token_refresh - apex_credential.c_token_id
- `p_token_value`: The value of the token.
- `p_token_expires`: The expiry date of the token.
- `p_token_scope`: OAuth scope this token is valid for. Separate multiple scopes with blanks. If left empty, the Web Credential's default scope will be assumed.

### `set_scope (procedure)`

```plsql
procedure set_scope(
    p_credential_static_id      in varchar2,
    p_scope                     in varchar2,
    p_named_scopes              in varchar2 default null );
```

This procedure changes the "scope" attribute of a Web Credential. All existing tokens for the given credential will be cleared.

**Parameters**

- `p_credential_static_id`: Credential static ID.
- `p_scope`: New Scope value to store within the Web Credential.
- `p_named_scopes`: JSON array with named scopes. If the invoker specifies a named scope, APEX will actually use the value from the property list. Specify NULL to leave the existing named scope list unchanged; an empty JSON array to clear…

### `set_session_credentials (procedure)`

```plsql
procedure set_session_credentials(
    p_credential_static_id  in varchar2,
    p_username              in varchar2,
    p_password              in varchar2 );
```

**Parameters**

- `p_credential_static_id`: Credential static ID
- `p_username`: Credential user name
- `p_password`: Credential password

### `set_session_credentials (procedure)`

```plsql
procedure set_session_credentials(
    p_credential_static_id  in varchar2,
    p_client_id             in varchar2,
    p_client_secret         in varchar2,
    p_namespace             in varchar2 default null,
    p_fingerprint           in varchar2 default null );
```

**Parameters**

- `p_credential_static_id`: Credential static ID
- `p_client_id`: Use Client ID for OAuth Credentials Use User OCID for OCI Credentials Use Cerificate for User Assertion Signing Certificate
- `p_client_secret`: Use Client Secret for OAuth Credentials Use Private Key for OCI Credentials Use Private Key for User Assertion Signing Certificate
- `p_namespace`: Use the Tenancy OCID for OCI Credentials Use Audience List for User Assertion Signing Certificate
- `p_fingerprint`: Use the Public Key Fingerprint for OCI Credentials Use Certificate Alias for User Assertion Signing Certificate

### `set_session_credentials (procedure)`

```plsql
procedure set_session_credentials(
    p_credential_static_id  in varchar2,
    p_key                   in varchar2,
    p_value                 in varchar2 );
```

**Parameters**

- `p_credential_static_id`: Credential static ID.
- `p_key`: Credential key (name of the HTTP Header or Query String Parameter).
- `p_value`: Credential secret value.

### `set_session_token (procedure)`

```plsql
procedure set_session_token(
    p_credential_static_id  in varchar2,
    p_token_type            in t_token_type,
    p_token_value           in varchar2,
    p_token_expires         in date,
    p_token_scope           in varchar2 default null );
```

This procedure sets a token into the provided credential for the duration of the current APEX session. The token is encrypted and can only be used by the current APEX session. Client ID and Client Secret aren't stored in the credential by this procedure.

**Parameters**

- `p_credential_static_id`: The credential static ID.
- `p_token_type`: One of the constants: - apex_credential.c_token_access - apex_credential.c_token_refresh - apex_credential.c_token_id
- `p_token_value`: The value of the token.
- `p_token_expires`: The expiry date of the token.
- `p_token_scope`: OAuth scope this token is valid for. Separate multiple scopes with blanks. If left empty, the Web Credential's default scope will be assumed.
