# APEX_INSTANCE_DEBUG

Source: `core/wwv_flow_instance_debug_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_INSTANCE_DEBUG_API`.

APEX debug APIs for instance administrators.

Full package contracts: [APEX_INSTANCE_DEBUG](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_INSTANCE_DEBUG.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `disable (procedure)`

```plsql
procedure disable;
```

This procedure disables instance debug level.

### `enable (procedure)`

```plsql
procedure enable;
```

This procedure enables instance debug level.

### `is_enabled (function)`

```plsql
function is_enabled
    return boolean;
```

Copyright (c) 2024, Oracle and/or its affiliates. NAME wwv_flow_instance_debug_api.sql DESCRIPTION APEX debug APIs for instance administrators. MODIFIED (MM/DD/YYYY) cneumuel 11/29/2024 - Created This procedure returns whether instance debug is enabled.

### `list_activity (procedure)`

```plsql
procedure list_activity (
    p_from_date      in date     default sysdate-5/1440,
    p_to_date        in date     default sysdate,
    p_app_id         in number   default null,
    p_page_id        in number   default null,
    p_workspace_name in varchar2 default null,
    p_session_id     in number   default null,
    p_user           in varchar2 default null,
    p_ip_address     in varchar2 default null,
    p_not_ip_address in varchar2 default null,
    p_error          in varchar2 default null,
    p_debug          in number   default null );
```

This script prints recent activity log entries. p_from_date: Start date/time of log entries (default sysdate - 5 min). p_to_date: Start date/time of log entries (default sysdate). p_app_id Restrict to the given application id (default null). p_page_id…

### `list_messages (procedure)`

```plsql
procedure list_messages (
    p_page_view_id in number );
```

List all messages for a given page view ID. Each APEX request which had debug enabled gets an unique page view ID.

**Parameters**

- `p_page_view_id`: The page view ID.

### `list_page_views (procedure)`

```plsql
procedure list_page_views (
    p_session_id in number  default null,
    p_max_rows   in number  default 30,
    p_show_d2    in boolean default false );
```

This procedure emits a report of the most recent APEX requests which had debug enabled.

**Parameters**

- `p_session_id`: Optionally restrict output to the given APEX session.
- `p_max_rows`: Restrict output to the given number of rows (default 30). The value must be between 1 and 10000.
- `p_show_d2`: If true, emit "@d2" prefix before page view IDs, to easily copy/paste in sqlplus. The d1.sql and ds.sql scripts set this parameter.
