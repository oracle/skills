# APEX_CUSTOM_AUTH

Source: `core/htmldb_custom_auth.sql` at `origin/release-26.1` (c7510cf46e); public package spec `HTMLDB_CUSTOM_AUTH`.

You can use the `APEX_CUSTOM_AUTH` package to perform various operations related to authentication and session management.

Full package contracts: [APEX_CUSTOM_AUTH](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_CUSTOM_AUTH.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `application_page_item_exists (function)`

```plsql
function application_page_item_exists (
    p_item_name in varchar2 )
    return boolean;
```

This function checks for the existence of a page-level item within the current page of an application.

**Parameters**

- `p_item_name`: The name of the page-level item.

**Returns:** A Boolean value (`TRUE` or `FALSE`).

### `current_page_is_public (function)`

```plsql
function current_page_is_public
    return boolean;
```

This function checks whether the current page's authentication attribute is set to `Page Is Public`

**Returns:** A Boolean value (`TRUE` or `FALSE`).

### `define_user_session (procedure)`

```plsql
procedure define_user_session(
    p_user in varchar2,
    p_session_id in number)
    ;
```

This procedure combines the `SET_USER` and `SET_SESSION_ID` procedures to create one call.

**Parameters**

- `p_user`: Login name of the user.
- `p_session_id`: The session ID.

### `get_cookie_props (procedure)`

```plsql
procedure get_cookie_props(
    p_app_id         in number,
    p_cookie_name   out varchar2,
    p_cookie_path   out varchar2,
    p_cookie_domain out varchar2,
    p_secure        out boolean)
    ;
```

This procedure obtains the properties of the session cookie used in the current authentication scheme for the specified application. These properties can be viewed directly in the App Builder by viewing the authentication scheme cookie attributes.

**Parameters**

- `p_app_id`: An application ID in the current workspace.
- `p_cookie_name`: The cookie name.
- `p_cookie_path`: The cookie path.
- `p_cookie_domain`: The cookie domain.
- `p_secure`: Flag to set secure property of cookie.

### `get_ldap_props (procedure)`

```plsql
procedure get_ldap_props(
    p_ldap_host          out varchar2,
    p_ldap_port          out integer,
    p_use_ssl            out varchar2,
    p_use_exact_dn       out varchar2,
    p_ldap_dn            out varchar2,
    p_search_filter      out varchar2,
    p_ldap_edit_function out varchar2)
    ;
```

This procedure obtains the LDAP attributes of the current authentication scheme for the current application. These properties can be viewed directly in App Builder by viewing the authentication scheme attributes.

**Parameters**

- `p_ldap_host`: LDAP host name.
- `p_ldap_port`: LDAP port number.
- `p_use_ssl`: Whether SSL is used.
- `p_use_exact_dn`: Whether exact distinguished names are used.
- `p_ldap_dn`: LDAP DN string.
- `p_search_filter`: The search filter used if exact DN is not used.
- `p_ldap_edit_function`: LDAP edit function name.

### `get_next_session_id (function)`

```plsql
function get_next_session_id
    return number;
```

Copyright (c) 2003, 2024, Oracle and/or its affiliates. You can use the `APEX_CUSTOM_AUTH` package to perform various operations related to authentication and session management. ! API package for flow developers using custom authentication. ! ! These…

**Returns:** This function returns a number.

### `get_security_group_id (function)`

```plsql
function get_security_group_id
    return number;
```

This function returns a number with the value of the security group ID that identifies the workspace of the current user.

### `get_session_id (function)`

```plsql
function get_session_id
    return number;
```

This function returns the `APEX_APPLICATION.G_INSTANCE` global variable (`NUMBER`).

### `get_session_id_from_cookie (function)`

```plsql
function get_session_id_from_cookie
    return number;
```

This function returns the Oracle APEX session ID located by the session cookie in a page request in the current browser session.

### `get_user (function)`

```plsql
function get_user
    return varchar2;
```

This function returns the `APEX_APPLICATION.G_USER` global variable (`VARCHAR2`).

### `get_username (function)`

```plsql
function get_username
    return varchar2;
```

This function returns user name registered with the current Oracle APEX session in the internal sessions table. This user name is usually the same as the authenticated user running the current page.

### `is_session_valid (function)`

```plsql
function is_session_valid
    return boolean;
```

This function is a Boolean result obtained from executing the current application's authentication scheme to determine if a valid session exists. This function returns the Boolean result of the authentication scheme's page sentry.

### `ldap_authenticate (function)`

```plsql
function ldap_authenticate(
    p_username           in varchar2,
    p_password           in varchar2,
    p_ldap_host          in varchar2,
    p_ldap_port          in number,
    p_use_ssl            in varchar2 default 'N',
    p_use_exact_dn       in varchar2 default 'Y',
    p_ldap_string        in varchar2,
    p_search_filter      in varchar2 default null,
    p_ldap_edit_function in varchar2,
    p_owner              in varchar2)
    return boolean
    ;
```

### `ldap_dnprep (function)`

```plsql
function ldap_dnprep(
    p_username in varchar2)
    return varchar2
   ;
```

This function replaces any occurrences of a period character ( . ) with an underscore character ( _ ) in the passed in p_username value and then returns that newly massaged username value.

**Parameters**

- `p_username`: Username value of end user.

### `logout (procedure), deprecated`

```plsql
procedure logout(
    p_this_app            in varchar2 default null,
    p_next_app_page_sess  in varchar2 default null,
    p_next_url            in varchar2 default null)
    ;
```

Use `APEX_AUTHENTICATION.LOGOUT` instead. This procedure causes a logout from the current session by unsetting the session cookie and redirecting to a new location.

**Parameters**

- `p_this_app`: Current application ID.
- `p_next_app_page_sess`: Application and page number to redirect to. Separate multiple pages using a colon (:) and optionally followed by a colon (:) and the session ID (if control over the session ID is desired).
- `p_next_url`: URL to redirect to (use this instead of `p_next_app_page_sess`).

### `logout_then_go_to_page (procedure)`

```plsql
procedure logout_then_go_to_page(
    p_args in varchar2 default null)
    ;
```

### `logout_then_go_to_url (procedure)`

```plsql
procedure logout_then_go_to_url(
    p_args in varchar2 default null)
    ;
```

### `portal_sso_sentry_v1 (function)`

```plsql
function portal_sso_sentry_v1
    return boolean
    ;
```

### `post_login (procedure)`

```plsql
procedure post_login(
    p_uname             in varchar2 default null,
    p_session_id        in varchar2 default null,
    p_app_page          in varchar2 default null,
    p_preserve_case     in boolean default false)
    ;
```

This procedure performs session registration, assuming the authentication step has been completed. It can be called only from within an Oracle APEX application page context.

**Parameters**

- `p_uname`: Login name of the user.
- `p_session_id`: Current Oracle APEX session ID.
- `p_app_page`: Current application ID. After login page separated by a colon (:).
- `p_preserve_case`: If `TRUE`, do not include `p_uname` in uppercase during session registration.

### `remove_session (procedure)`

```plsql
procedure remove_session
    ;
```

### `session_id_exists (function)`

```plsql
function session_id_exists
    return boolean;
```

This function returns a Boolean result based on the global package variable containing the current Oracle APEX session ID.

**Returns:** `TRUE` if the result is a positive number; returns `FALSE` if the result is a negative number.

### `set_session_id (procedure)`

```plsql
procedure set_session_id(
    p_session_id in number);
```

This procedure sets the `APEX_APPLICATION.G_INSTANCE` global variable (`NUMBER`).

**Parameters**

- `p_session_id`: The session ID to be registered.

### `set_session_id_to_next_value (procedure)`

```plsql
procedure set_session_id_to_next_value
    ;
```

This procedure combines the operation of `GET_NEXT_SESSION_ID` and `SET_SESSION_ID` in one call.

### `set_user (procedure)`

```plsql
procedure set_user (
    p_user in varchar2);
```

This procedure sets the `APEX_APPLICATION.G_USER` global variable (`VARCHAR2`).

**Parameters**

- `p_user`: The user ID to be registered.
