# APEX_SESSION

Source: `core/wwv_flow_session_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_SESSION_API`.

The `APEX_SESSION` package enables you to configure Oracle APEX sessions.

Full package contracts: [APEX_SESSION](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_SESSION.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `attach (procedure)`

```plsql
procedure attach (
    p_app_id     in number,
    p_page_id    in number,
    p_session_id in number );
```

This procedure sets the environment and runs the Initialization PL/SQL Code based on the given application and current session.

**Parameters**

- `p_app_id`: The application ID.
- `p_page_id`: The application page.
- `p_session_id`: The session ID.

### `create_session (procedure)`

```plsql
procedure create_session (
    p_app_id                   in number,
    p_page_id                  in number,
    p_username                 in varchar2,
    p_call_post_authentication in boolean default false );
```

This procedure creates a new session for the given application, sets environment and runs the application's Initialization PL/SQL Code. Note: The `CREATE_SESSION` procedure is not supported in the SQL Commands and SQL Scripts tools within SQL Workshop.

**Parameters**

- `p_app_id`: The application ID.
- `p_page_id`: The application page.
- `p_username`: The session user.
- `p_call_post_authentication`: If `TRUE`, call the post-authentication procedure. The default is `FALSE`.

### `delete_session (procedure)`

```plsql
procedure delete_session (
    p_session_id in number default wwv_flow.g_instance );
```

This procedure deletes the session with the given ID. If the session is currently attached, call the application's Cleanup PL/SQL Code and reset the environment.

**Parameters**

- `p_session_id`: The session ID.

### `detach (procedure)`

```plsql
procedure detach;
```

This procedure detaches from the current session, resets the environment and runs the application's Cleanup PL/SQL Code. This procedure does nothing if no session is attached.

### `emit_timeouts (procedure)`

```plsql
procedure emit_timeouts (
    p_app_id        in number,
    p_session_id    in number,
    p_reset_idle    in varchar2 default 'N' );
```

This procedure emits the current session's timeout information to the buffer. A JSON object is emitted in the following format: { idle_time_ms: 17, // time left in ms before the idle timeout life_time_ms: 270, // time left in ms before the max timeout…

**Parameters**

- `p_app_id`: The application ID.
- `p_session_id`: The session ID.
- `p_reset_idle`: Determines if idle time should be reset with the call.

### `enable_deep_sec_data_roles (procedure)`

```plsql
procedure enable_deep_sec_data_roles(
    p_data_roles           in wwv_flow_t_varchar2 default null,
    p_current_request_only in boolean             default true );
```

This procedure allows to enable Deep Data Security data roles, which are granted to the application, but are not enabled by default (role elevation). The list of additional (elevated) data roles is maintained in the APEX session. Passing an empty list or…

**Parameters**

- `p_data_roles`: List of data roles (granted to the application) to enable.
- `p_current_request_only`: Whether to only enable the data roles for the current request (page view, AJAX or page processing request)

### `set_debug (procedure)`

```plsql
procedure set_debug (
    p_session_id in number default wwv_flow.g_instance,
    p_level      in wwv_flow_debug_api.t_log_level );
```

Copyright (c) 2016, 2026, Oracle and/or its affiliates. NAME wwv_flow_session_api.sql DESCRIPTION The `APEX_SESSION` package enables you to configure Oracle APEX sessions. MODIFIED (MM/DD/YYYY) cneumuel 01/26/2016 - Created This procedure sets the debug…

**Parameters**

- `p_session_id`: The session ID. The session must belong to the current workspace or the caller must be able to set the session's workspace.
- `p_level`: The debug level. `NULL` disables debug, 1-9 sets a debug level.

### `set_tenant_id (procedure)`

```plsql
procedure set_tenant_id (
    p_tenant_id     in varchar2 );
```

This procedure is used to associate a session with a tenant ID which can be used for building multitenant Oracle APEX applications. Once set, the value of the current tenant can be retrieved using the built-in `APP_TENANT_ID`.

**Parameters**

- `p_tenant_id`: The tenant id.

### `set_trace (procedure)`

```plsql
procedure set_trace (
    p_session_id in number default wwv_flow.g_instance,
    p_mode       in varchar2 );
```

This procedure sets trace mode in all future requests of a session.

**Parameters**

- `p_session_id`: The session ID. The session must belong to the current workspace or the caller must be able to set the session's workspace.
- `p_mode`: The trace mode. `NULL` disables trace, `SQL` enables SQL trace.
