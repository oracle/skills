# APEX_WORKSPACE_USER

Source: `core/wwv_flow_workspace_user_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_WORKSPACE_USER_API`.

Mid-term, this package will provide all necessary APIs for workspace user management and the old ones in APEX_UTIL will be deprecated. For now (5.1), we just expose the new required APIs for ORDS. RUNTIME DEPLOYMENT:…

Full package contracts: [APEX_WORKSPACE_USER](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_WORKSPACE_USER.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `authenticate (function)`

```plsql
function authenticate (
    p_user_name                in varchar2,
    p_password                 in varchar2,
    p_workspace                in varchar2 default null )
    return t_authentication_result;
```

Verify user credentials. This function is meant to be used for password checking outside of an APEX context. PARAMETERS p_user_name: User name p_password: User password p_workspace: User's workspace name. If null and a current workspace is set, verifies the…

### `verify_session (function)`

```plsql
function verify_session (
    p_app_id                   in number,
    p_session_id               in number )
    return t_authentication_result;
```

Use this function from non-APEX web applications, to verify session information and return authentication/user information. PARAMETERS p_app_id: Application ID. p_session_id: Application session. RETURNS A t_authentication_result record. On success, the…
