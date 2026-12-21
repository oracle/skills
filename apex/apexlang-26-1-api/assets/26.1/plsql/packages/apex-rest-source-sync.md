# APEX_REST_SOURCE_SYNC

Source: `core/wwv_flow_web_src_sync_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_WEB_SRC_SYNC_API`.

The `APEX_REST_SOURCE_SYNC` package enables you to synchronize data between tables by merging rows immediatly or at scheduled intervals.

Full package contracts: [APEX_REST_SOURCE_SYNC](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_REST_SOURCE_SYNC.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `disable (procedure)`

```plsql
procedure disable(
    p_application_id         in number   default wwv_flow.g_flow_id,
    p_module_static_id       in varchar2 );
```

This procedure disables automatic synchronization.

**Parameters**

- `p_application_id`: (optional) The application ID.
- `p_module_static_id`: Static ID to identify the REST Data Source.

### `dynamic_synchronize_data (procedure)`

```plsql
procedure dynamic_synchronize_data(
    p_module_static_id          in varchar2,
    p_sync_static_id            in varchar2,
    p_sync_external_filter_expr in varchar2                       default null,
    p_sync_parameters           in wwv_flow_exec_api.t_parameters default wwv_flow_exec_api.c_empty_parameters,
    p_application_id            in number                         default wwv_flow.g_flow_id );
```

This procedure executes a dynamic data synchronization to the local table, based on the provided parameters. The predefined synchronization steps are not executed.

**Parameters**

- `p_module_static_id`: Static ID to identify the REST Data Source.
- `p_sync_static_id`: Static ID for this dynamic synchronization
- `p_sync_external_filter_expr`: External filter expression to use for this synchronization.
- `p_sync_parameters`: REST Data Source parameters to use for this synchronization.
- `p_application_id`: (Optional) ID of the application containing the REST Data Source.

### `enable (procedure)`

```plsql
procedure enable(
    p_application_id         in number   default wwv_flow.g_flow_id,
    p_module_static_id       in varchar2 );
```

This procedure enables automatic synchronization.

**Parameters**

- `p_application_id`: (optional) The application ID.
- `p_module_static_id`: Static ID to identify the REST Data Source.

### `get_last_sync_timestamp (function)`

```plsql
function get_last_sync_timestamp(
    p_module_static_id      in varchar2,
    p_application_id        in number   default wwv_flow.g_flow_id )
    return timestamp with time zone;
```

This function returns the timestamp of the last successful sync operation.

**Parameters**

- `p_module_static_id`: Static ID to identify the REST Data Source.
- `p_application_id`: (optional) ID of the application containing the REST Data Source.

**Returns:** The timestamp of the last successful sync operation.

### `get_sync_table_definition_sql (function)`

```plsql
function get_sync_table_definition_sql(
    p_module_static_id      in varchar2,
    p_application_id        in number  default wwv_flow.g_flow_id,
    p_include_drop_columns  in boolean default false )
    return varchar2;
```

This function generates SQL to synchronize the local table definition with the data profile..

**Parameters**

- `p_module_static_id`: Static ID to identify the REST Data Source.
- `p_application_id`: (Optional) ID of the application containing the REST Data Source.
- `p_include_drop_columns`: If `TRUE`, generate `ALTER TABLE DROP COLUMN` statements for columns which do not exist in the data profile any more.

### `is_running (function)`

```plsql
function is_running(
    p_application_id        in number   default wwv_flow.g_flow_id,
    p_module_static_id      in varchar2 )
    return boolean;
```

This function determines whether synchronization for the given REST data source is currently running.

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_module_static_id`: Static ID of the automation to disable.

**Returns:** `TRUE`, if synchronization is currently running, `FALSE` otherwise.

### `reschedule (procedure)`

```plsql
procedure reschedule (
    p_application_id         in number                   default wwv_flow.g_flow_id,
    p_module_static_id       in varchar2,
    p_next_run_at            in timestamp with time zone default systimestamp );
```

This procedure sets the next scheduled execution timestamp of the synchronization.

**Parameters**

- `p_application_id`: (optional) The application ID.
- `p_module_static_id`: static ID to identify the REST Data Source
- `p_next_run_at`: Timestamp to execute the next synchronization

### `synchronize_data (procedure)`

```plsql
procedure synchronize_data(
    p_module_static_id      in varchar2,
    p_run_in_background     in boolean default false,
    p_application_id        in number  default wwv_flow.g_flow_id );
```

This procedure executes the configured data synchronization to the local table. This procedure requires an APEX session context.

**Parameters**

- `p_module_static_id`: Static ID to identify the REST Data Source.
- `p_run_in_background`: If `TRUE`, synchronization will run in the background, as a one-time `DBMS_SCHEDULER` job.
- `p_application_id`: (Optional) ID of the application containing the REST Data Source.

### `synchronize_table_definition (procedure)`

```plsql
procedure synchronize_table_definition(
    p_module_static_id      in varchar2,
    p_application_id        in number  default wwv_flow.g_flow_id,
    p_drop_unused_columns   in boolean default false );
```

Copyright (c) 2020, 2025, Oracle and/or its affiliates. The `APEX_REST_SOURCE_SYNC` package enables you to synchronize data between tables by merging rows immediatly or at scheduled intervals. Filename: wwv_flow_web_src_sync_api.sql Modified: cczarski…

**Parameters**

- `p_module_static_id`: Static ID to identify the REST Data Source.
- `p_application_id`: (Optional) ID of the application containing the REST Data Source.
- `p_drop_unused_columns`: If `TRUE`, the procedure will also drop columns which do not exist in the data profile any more.

### `terminate (procedure)`

```plsql
procedure terminate(
    p_application_id         in number   default wwv_flow.g_flow_id,
    p_module_static_id       in varchar2 );
```

Terminates a running synchronization job for the REST Data Source

**Parameters**

- `p_application_id`: (optional) the application ID
- `p_module_static_id`: static ID to identify the REST Data Source
