# APEX_AUTHENTICATION

Source: `core/wwv_flow_authentication_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_AUTHENTICATION_API`.

The `APEX_AUTHENTICATION` package provides a public API for authentication plug-ins.

Full package contracts: [APEX_AUTHENTICATION](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_AUTHENTICATION.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `callback (procedure)`

```plsql
procedure callback (
    p_session_id      in number   default null,
    p_app_id          in number   default null,
    p_ajax_identifier in varchar2 default null,
    p_page_id         in number   default null,
    p_x01             in varchar2 default null,
    p_x02             in varchar2 default null,
    p_x03             in varchar2 default null,
    p_x04             in varchar2 default null,
    p_x05             in varchar2 default null,
    p_x06             in varchar2 default null,
    p_x07             in varchar2 default null,
    p_x08             in varchar2 default null,
    p_x09             in varchar2 default null,
    p_x10             in varchar2 default null,
    state             in varchar2 default null,
    code              in varchar2 default null,
    error             in varchar2 default null,
    error_description in varchar2 default null,
    error_uri         in varchar2 default null,
    error_reason      in varchar2 default null,
    error_code        in varchar2 default null,
    error_message     in varchar2 default null,
    authuser          in varchar2 default null,
    session_state     in varchar2 default null,
    prompt            in varchar2 default null,
    hd                in varchar2 default null,
    scope             in varchar2 default null,
    realmID           in varchar2 default null,
    session_token     in varchar2 default null );
```

This procedure is the landing resource for external login pages. Call this procedure directly from the browser. Note: The parameters which are marked with "OAuth2" should not be used for custom callback URLs. They are only used if this procedure is used for Social Sign-In. These parameters are…

**Parameters**

- `p_session_id`: The Oracle APEX session identifier.
- `p_app_id`: The database application identifier.
- `p_page_id`: Optional page identifier.
- `p_ajax_identifier`: The system generated Ajax identifier. See `APEX_PLUGIN.GET_AJAX_IDENTIFIER`. p_x01 ... p_x10: Optional parameters that the external login passes to the authentication plugin.
- `state`: OAuth2.
- `code`: OAuth2.
- `error`: OAuth2.
- `error_description`: OAuth2.
- `error_uri`: OAuth2.
- `error_reason`: OAuth2.
- `error_code`: OAuth2.
- `error_message`: OAuth2.
- `authuser`: OAuth2.
- `session_state`: OAuth2.
- `prompt`: OAuth2.
- `hd`: OAuth2.
- `scope`: OAuth2.
- `realmID`: OAuth2.
- `session_token`: OAuth2.

### `callback2 (procedure)`

```plsql
procedure callback2 (
    p_session_id      in number   default null,
    p_app_id          in number   default null,
    p_ajax_identifier in varchar2 default null,
    p_page_id         in number   default null,
    p_x01             in varchar2 default null,
    p_x02             in varchar2 default null,
    p_x03             in varchar2 default null,
    p_x04             in varchar2 default null,
    p_x05             in varchar2 default null,
    p_x06             in varchar2 default null,
    p_x07             in varchar2 default null,
    p_x08             in varchar2 default null,
    p_x09             in varchar2 default null,
    p_x10             in varchar2 default null,
    state             in varchar2 default null,
    code              in varchar2 default null,
    error             in varchar2 default null,
    error_description in varchar2 default null,
    error_uri         in varchar2 default null,
    error_reason      in varchar2 default null,
    error_code        in varchar2 default null,
    error_message     in varchar2 default null,
    authuser          in varchar2 default null,
    session_state     in varchar2 default null,
    prompt            in varchar2 default null,
    hd                in varchar2 default null,
    scope             in varchar2 default null,
    realmID           in varchar2 default null,
    session_token     in varchar2 default null  );
```

This procedure is an alternative to `CALLBACK`.

**Parameters**

- `p_session_id`: The Oracle APEX session identifier.
- `p_app_id`: The database application identifier.
- `p_page_id`: Optional page identifier.
- `p_ajax_identifier`: The system generated Ajax identifier. See `APEX_PLUGIN.GET_AJAX_IDENTIFIER`. p_x01 ... p_x10: Optional parameters that the external login passes to the authentication plugin.
- `state`: OAuth2.
- `code`: OAuth2.
- `error`: OAuth2.
- `error_description`: OAuth2.
- `error_uri`: OAuth2.
- `error_reason`: OAuth2.
- `error_code`: OAuth2.
- `error_message`: OAuth2.
- `authuser`: OAuth2.
- `session_state`: OAuth2.
- `prompt`: OAuth2.
- `hd`: OAuth2.
- `scope`: OAuth2.
- `realmID`: OAuth2.
- `session_token`: OAuth2.

### `get_callback_url (function)`

```plsql
function get_callback_url (
    p_x01             in varchar2 default null,
    p_x02             in varchar2 default null,
    p_x03             in varchar2 default null,
    p_x04             in varchar2 default null,
    p_x05             in varchar2 default null,
    p_x06             in varchar2 default null,
    p_x07             in varchar2 default null,
    p_x08             in varchar2 default null,
    p_x09             in varchar2 default null,
    p_x10             in varchar2 default null,
    p_callback_name   in varchar2 default null )
    return varchar2;
```

This function is a plugin helper function to return a URL that is used as a landing request for external login pages. When the browser sends the request, it triggers the authentication plugin ajax callback, which can be used to log the user in.

**Parameters**

- `p_callback_name`: Optional public name of the callback, defaults to `APEX_AUTHENTICATION.CALLBACK`.

### `get_login_username_cookie (function)`

```plsql
function get_login_username_cookie (
    p_cookie_name in varchar2 default c_default_username_cookie )
    return varchar2;
```

This function reads the cookie with the username from the default login page.

**Parameters**

- `p_cookie_name`: The cookie name which stores the username in the browser.

### `groups_from_token (function)`

```plsql
function groups_from_token(
    p_group_names_path_expr in varchar2 )
    return wwv_flow_t_varchar2;
```

Returns the list of tokens from current social sign in ID or access token. To be called in the Post-Authentication logic of an authentication scheme.

**Parameters**

- `p_group_names_path_expr`: JSON Path expression pointing to the "name" attribute for each group. May contain array steps. Defaults to `$.groups[*].name`.

**Returns:** List of group names as APEX_T_VARCHAR2. Example 1: Enables all groups from the token as dynamic groups and emits to debug output. declare l_group_names apex_t_varchar2; begin l_group_names := apex_authentication.groups_from_token(…

### `is_authenticated (function)`

```plsql
function is_authenticated
    return boolean;
```

This function checks if the user is authenticated in the session and returns TRUE if the user is already logged in or FALSE if the user of the current session is not yet authenticated.

### `is_public_user (function)`

```plsql
function is_public_user
    return boolean;
```

This function checks if the user is not authenticated in the session. A FALSE is returned if the user is already logged on or TRUE if the user of the current session is not yet authenticated.

### `login (procedure)`

```plsql
procedure login (
    p_username            in varchar2,
    p_password            in varchar2,
    p_uppercase_username  in boolean default true,
    p_set_persistent_auth in boolean default false );
```

This procedure authenticates the user in the current session. Login processing has the following steps: 1. Run authentication scheme's pre-authentication procedure. 2. Run authentication scheme's authentication function to check the user credentials…

**Parameters**

- `p_username`: The user's name.
- `p_password`: The user's password.
- `p_uppercase_username`: If TRUE then P_USERNAME is converted to uppercase.
- `p_set_persistent_auth`: If TRUE then persistent authentication cookie is set. Persistent authentication needs to be enabled on instance level.

### `logout (procedure)`

```plsql
procedure logout (
    p_session_id in number default null,
    p_app_id     in number default null );
```

This procedure closes the session and redirects to the application's home page. Call this procedure directly from the browser.

**Parameters**

- `p_session_id`: The Oracle APEX session identifier of the session to close.
- `p_app_id`: The database application identifier.

### `persistent_auth_enabled (function)`

```plsql
function persistent_auth_enabled
    return boolean;
```

This function returns whether persistent authentication is enabled on the instance. Instance administrators can control this value with the parameter `ALLOW_PERSISTENT_AUTHENTICATION`.

**Returns:** This function returns TRUE if instance parameter `ALLOW_PERSISTENT_AUTHENTICATION` is set to Y, and FALSE if set to N or not set.

### `persistent_cookies_enabled (function)`

```plsql
function persistent_cookies_enabled
    return boolean;
```

This function returns whether persistent cookies are enabled on the instance. Instance administrators can control this value with the parameter `WORKSPACE_NAME_USER_COOKIE`.

**Returns:** This function returns TRUE if instance parameter `WORKSPACE_NAME_USER_COOKIE` is set to Y or not set, and FALSE if set to N.

### `post_login (procedure)`

```plsql
procedure post_login (
    p_username           in varchar2,
    p_password           in varchar2 default null,
    p_uppercase_username in boolean  default true );
```

This procedure authenticates the user in the current session. It runs a subset of `APEX_AUTHENTICATION.LOGIN`, without steps 1 and 2. For steps, see `APEX_AUTHENTICATION.LOGIN`. It is primarily useful in authentication schemes where user credentials checking…

**Parameters**

- `p_username`: The user's name.
- `p_password`: The user's password.
- `p_uppercase_username`: If `TRUE` then `P_USERNAME` is converted to uppercase.

### `remove_current_persistent_auth (procedure)`

```plsql
procedure remove_current_persistent_auth;
```

This procedure will remove the Persistent Authentication entry for the user's current browser.

### `remove_persistent_auth (procedure)`

```plsql
procedure remove_persistent_auth (
    p_username in varchar2 );
```

This procedure will remove all Persistent Authentication entries and end all related sessions in the current workspace.

**Parameters**

- `p_username`: The user's name. Use NULL to remove persistent authentication for all users of the workspace.

### `saml_callback (procedure)`

```plsql
procedure saml_callback (
    SAMLResponse      in varchar2 default null,
    SAMLRequest       in varchar2 default null,
    RelayState        in varchar2 default null,
    SigAlg            in varchar2 default null,
    Signature         in varchar2 default null );
```

Landing resource for SAML authentication. To be called directly from the browser by the SAML identity provider.

**Parameters**

- `SAMLResponse`: The base64-encoded SAML response. For `GET` requests, APEX assumes that the data is also deflated.
- `SAMLRequest`: Request from the IP to APEX (e.g. logout), same format as SAMLRESPONSE.
- `RelayState`: APEX session specific data.
- `SigAlg`: Signature algorithm.
- `Signature`: Signature value.

### `saml_metadata (procedure)`

```plsql
procedure saml_metadata (
    p_app_id          in number default null );
```

Emit the SAML metadata for the given application or for the APEX instance.

**Parameters**

- `p_app_id`: The ID of the application for which service provider metadata should be generated. If NULL or if the application's SAML authentication is configured to use instance mode, generate metadata using the SAML instance…

### `send_login_username_cookie (procedure)`

```plsql
procedure send_login_username_cookie (
    p_username    in varchar2,
    p_cookie_name in varchar2 default c_default_username_cookie,
    p_consent     in boolean  default false );
```

This procedure sends a cookie with the username.

**Parameters**

- `p_username`: The user's name.
- `p_cookie_name`: The cookie name which stores `P_USERNAME` in the browser.
- `p_consent`: Control if the cookie should actually be sent. - If TRUE, assume the user gave consent to send the cookie. - If FALSE, do not send the cookie. - If there is no consent and the cookie already exists, the procedure…
