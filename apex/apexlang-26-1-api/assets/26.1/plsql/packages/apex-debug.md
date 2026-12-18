# APEX_DEBUG / APEX_DEBUG_MESSAGE

Source: `core/wwv_flow_debug_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_DEBUG_API`.

The `APEX_DEBUG` package provides utility functions for managing the debug message log. Specifically, this package provides the necessary APIs to instrument and debug PL/SQL code contained within your Oracle APEX…

Full package contracts: [APEX_DEBUG](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_DEBUG.html), [APEX_DEBUG_MESSAGE](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_DEBUG_MESSAGE.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `disable (procedure)`

```plsql
procedure disable;
```

This procedure turns off debug messaging.

### `disable_dbms_output (procedure)`

```plsql
procedure disable_dbms_output;
```

This procedure stops writing all debug logs also via `DBMS_OUTPUT`.

### `enable (procedure)`

```plsql
procedure enable (
    p_level in t_log_level default c_log_level_info );
```

This procedure turns on debug messaging. You can specify, by level of importance, the types of debug messages that are monitored. Note: You only need to call `ENABLE` procedure once per page view or page accept.

**Parameters**

- `p_level`: Level or levels of messages to log. Must be an integer from 1 to 9, where level 1 is the most important messages and level 4 (the default) is the least important. Setting to a specific level logs messages both at that…

### `enable_dbms_output (procedure)`

```plsql
procedure enable_dbms_output (
    p_prefix in varchar2 default '# APEX|' );
```

This procedure writes all debug logs via `DBMS_OUTPUT`. If debug is disabled, this call also enables it with log level `C_LOG_LEVEL_WARN`. You have to set a debug level higher than `C_LOG_LEVEL_WARN` for finer grained debug output. The output 95 starts with…

**Parameters**

- `p_prefix`: Prefix for lines that go to `dbms_output`, default `# APEX|`.

### `enter (procedure)`

```plsql
procedure enter (
    p_routine_name     in varchar2,
    p_name01           in varchar2    default null,
    p_value01          in varchar2    default null,
    p_name02           in varchar2    default null,
    p_value02          in varchar2    default null,
    p_name03           in varchar2    default null,
    p_value03          in varchar2    default null,
    p_name04           in varchar2    default null,
    p_value04          in varchar2    default null,
    p_name05           in varchar2    default null,
    p_value05          in varchar2    default null,
    p_name06           in varchar2    default null,
    p_value06          in varchar2    default null,
    p_name07           in varchar2    default null,
    p_value07          in varchar2    default null,
    p_name08           in varchar2    default null,
    p_value08          in varchar2    default null,
    p_name09           in varchar2    default null,
    p_value09          in varchar2    default null,
    p_name10           in varchar2    default null,
    p_value10          in varchar2    default null,
    p_value_max_length in pls_integer default 1000 );
```

This procedure logs messages at level `C_LOG_LEVEL_APP_ENTER`. Use `APEX_DEBUG.ENTER` to log the routine name and it's arguments at the beginning of a procedure or function.

**Parameters**

- `p_routine_name`: The name of the procedure or function. p_name01 ... p_name10: The procedure or function parameter name. p_value01 ... p_value10: The procedure or function parameter value.
- `p_value_max_length`: The `p_valuexx` values is truncated to this length.

### `error (procedure)`

```plsql
procedure error (
    p_message    in varchar2,
    p0           in varchar2    default null,
    p1           in varchar2    default null,
    p2           in varchar2    default null,
    p3           in varchar2    default null,
    p4           in varchar2    default null,
    p5           in varchar2    default null,
    p6           in varchar2    default null,
    p7           in varchar2    default null,
    p8           in varchar2    default null,
    p9           in varchar2    default null,
    p_max_length in pls_integer default 1000 );
```

This procedure logs messages at level `C_LOG_LEVEL_ERROR` . This procedure always logs, even if debug mode is turned off.

**Parameters**

- `p_message`: The debug message. Occurrences of `%s` are replaced by `P0` to `P19`, as in `UTL_LMS.FORMAT_MESSAGE` and C's sprintf. Occurrences of `%%` represent the special character `%`. Occurrences of `%<n>` are replaced by…
- `p_max_length`: The `p<n>` values are truncated to this length.

### `get_last_message_id (function)`

```plsql
function get_last_message_id
    return number;
```

This function returns the identifier for the last debug message that was generated in this session. The value is `NULL` until the first debug message has been generated.

### `get_page_view_id (function)`

```plsql
function get_page_view_id
    return number;
```

This function returns the current page view identifier, which is a unique ID for each browser request or standalone database session. The value is `NULL` until the first debug message has been generated.

### `info (procedure)`

```plsql
procedure info (
    p_message    in varchar2,
    p0           in varchar2    default null,
    p1           in varchar2    default null,
    p2           in varchar2    default null,
    p3           in varchar2    default null,
    p4           in varchar2    default null,
    p5           in varchar2    default null,
    p6           in varchar2    default null,
    p7           in varchar2    default null,
    p8           in varchar2    default null,
    p9           in varchar2    default null,
    p_max_length in pls_integer default 1000 );
```

This procedure logs messages at level `C_LOG_LEVEL_INFO`.

**Parameters**

- `p_message`: The debug message. Occurrences of `%s` are replaced by `P0` to `P19`, as in `UTL_LMS.FORMAT_MESSAGE` and C's sprintf. Occurrences of `%%` represent the special character `%`. Occurrences of `%<n>` are replaced by…
- `p_max_length`: The `p<n>` values are truncated to this length.

### `log_dbms_output (procedure)`

```plsql
procedure log_dbms_output;
```

This procedure writes the contents of `DBMS_OUTPUT.GET_LINES` to the debug log. Messages of legacy applications which use `DBMS_OUTPUT` are copied into the debug log. In order to write to the debug log, `DBMS_OUTPUT.ENABLE` must be performed.

### `log_long_message (procedure)`

```plsql
procedure log_long_message (
    p_message in varchar2    default null,
    p_enabled in boolean     default false,
    p_level   in t_log_level default c_log_level_app_trace );
```

Use this procedure to emit debug messages from PL/SQL components of Application Express, or PL/SQL procedures and functions. This procedure is the same as `LOG_MESSAGE`, except it allows logging of much longer messages, which are subsequently split into… Note: As a best practice, Oracle recommends using shorter…

**Parameters**

- `p_message`: Log long message with maximum size of 32767 bytes.
- `p_enabled`: Set to `TRUE` to always log messages, irrespective of whether debugging is enabled. Set to `FALSE` to only log messages if debugging is enabled.
- `p_level`: Identifies the level of the long log message. See "Constants."

### `log_message (procedure), deprecated`

```plsql
procedure log_message (
    p_message in varchar2    default null,
    p_enabled in boolean     default false,
    p_level   in t_log_level default c_log_level_app_trace );
```

You should no longer use this feature since it may be removed in future releases. Use one of the following procedures instead: `MESSAGE`, `ERROR`, `WARN`, `TRACE`, `INFO`.

**Parameters**

- `p_message`: The debug message with a maximum length of 1000 bytes.
- `p_enabled`: Messages are logged when logging is enabled, setting a value of `TRUE` enables logging.
- `p_level`: Identifies the level of the log message where 1 is most important and 9 is least important. This is an integer value.

**Deprecated:** This functionality is deprecated.

### `log_page_session_state (procedure)`

```plsql
procedure log_page_session_state (
    p_page_id in number      default null,
    p_enabled in boolean     default false,
    p_level   in t_log_level default c_log_level_app_trace );
```

This procedure logs the session's item values.

**Parameters**

- `p_page_id`: Identifies a page within the current application and workspace context.
- `p_enabled`: Messages are logged when logging is enabled, setting a value of `TRUE` enables logging.
- `p_level`: Identifies the level of the log message where 1 is most important, 9 is least important. Must be an integer value.

### `message (procedure)`

```plsql
procedure message (
    p_message    in varchar2,
    p0           in varchar2    default null,
    p1           in varchar2    default null,
    p2           in varchar2    default null,
    p3           in varchar2    default null,
    p4           in varchar2    default null,
    p5           in varchar2    default null,
    p6           in varchar2    default null,
    p7           in varchar2    default null,
    p8           in varchar2    default null,
    p9           in varchar2    default null,
    p10          in varchar2    default null,
    p11          in varchar2    default null,
    p12          in varchar2    default null,
    p13          in varchar2    default null,
    p14          in varchar2    default null,
    p15          in varchar2    default null,
    p16          in varchar2    default null,
    p17          in varchar2    default null,
    p18          in varchar2    default null,
    p19          in varchar2    default null,
    p_max_length in pls_integer default 1000,
    p_level      in t_log_level default c_log_level_info,
    p_force      in boolean     default false );
```

This procedure logs a formatted debug message, general version.

**Parameters**

- `p_message`: The debug message. Occurrences of `%s` are replaced by `P0` to `P19`, as in `UTL_LMS.FORMAT_MESSAGE` and C's sprintf. Occurrences of `%%` represent the special character `%`. Occurrences of `%<n>` are replaced by…
- `p_max_length`: The `p<n>` values are truncated to this length.
- `p_level`: The log level for the message, default is `C_LOG_LEVEL_INFO`. See `C_LOG_LEVEL_*` constants.
- `p_force`: If `TRUE`, this generates a debug message even if the page is not rendered in debug mode or `p_level` is greater than the configured debug messaging (using the URL or using the `ENABLE` procedure).

### `remove_debug_by_age (procedure)`

```plsql
procedure remove_debug_by_age (
    p_application_id  in number,
    p_older_than_days in number);
```

**Parameters**

- `p_application_id`: The application ID of the application.
- `p_older_than_days`: The number of days data can exist in the debug message log before it is deleted.

### `remove_debug_by_app (procedure)`

```plsql
procedure remove_debug_by_app (
    p_application_id in number);
```

Use this procedure to delete from the debug message log all data belonging to a specified application.

**Parameters**

- `p_application_id`: The application ID of the application.

### `remove_debug_by_view (procedure)`

```plsql
procedure remove_debug_by_view (
    p_application_id in number,
    p_view_id        in number);
```

Use this procedure to delete all data for a specified view from the message log.

**Parameters**

- `p_application_id`: The application ID of the application.
- `p_view_id`: The view ID of the view.

### `remove_session_messages (procedure)`

```plsql
procedure remove_session_messages (
    p_session in number default null );
```

This procedure deletes from the debug message log all data for a given session in your workspace, defaults to your current session.

**Parameters**

- `p_session`: The session ID. Defaults to your current session.

### `tochar (function)`

```plsql
function tochar (
    p_value in boolean )
    return varchar2;
```

This function converts a `BOOLEAN` to a `VARCHAR2`.

**Parameters**

- `p_value`: A `BOOLEAN` that is converted to `FALSE` or `TRUE` respectively.

### `trace (procedure)`

```plsql
procedure trace (
    p_message    in varchar2,
    p0           in varchar2    default null,
    p1           in varchar2    default null,
    p2           in varchar2    default null,
    p3           in varchar2    default null,
    p4           in varchar2    default null,
    p5           in varchar2    default null,
    p6           in varchar2    default null,
    p7           in varchar2    default null,
    p8           in varchar2    default null,
    p9           in varchar2    default null,
    p_max_length in pls_integer default 1000 );
```

This procedure logs messages at level `C_LOG_LEVEL_APP_TRACE`.

**Parameters**

- `p_message`: The debug message. Occurrences of `%s` are replaced by `P0` to `P19`, as in `UTL_LMS.FORMAT_MESSAGE` and C's sprintf. Occurrences of `%%` represent the special character `%`. Occurrences of `%<n>` are replaced by…
- `p_max_length`: The `p<n>` values are truncated to this length.

### `warn (procedure)`

```plsql
procedure warn (
    p_message    in varchar2,
    p0           in varchar2    default null,
    p1           in varchar2    default null,
    p2           in varchar2    default null,
    p3           in varchar2    default null,
    p4           in varchar2    default null,
    p5           in varchar2    default null,
    p6           in varchar2    default null,
    p7           in varchar2    default null,
    p8           in varchar2    default null,
    p9           in varchar2    default null,
    p_max_length in pls_integer default 1000 );
```

This procedure logs messages at level `C_LOG_LEVEL_WARN`.

**Parameters**

- `p_message`: The debug message. Occurrences of `%s` are replaced by `P0` to `P19`, as in `UTL_LMS.FORMAT_MESSAGE` and C's sprintf. Occurrences of `%%` represent the special character `%`. Occurrences of `%<n>` are replaced by…
- `p_max_length`: The `p<n>` values are truncated to this length.
