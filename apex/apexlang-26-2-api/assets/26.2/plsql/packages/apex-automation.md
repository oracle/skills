# APEX_AUTOMATION

Source: `core/wwv_flow_automation_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_AUTOMATION_API`.

The `APEX_AUTOMATION` package provides automated functionality to your environment. Automations are a sequential set of actions which are triggered by query results. Use automations to monitor data and then perform the…

Full package contracts: [APEX_AUTOMATION](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_AUTOMATION.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `abort (procedure), deprecated`

```plsql
procedure abort(
    p_application_id in number   default wwv_flow.g_flow_id,
    p_static_id      in varchar2 );
```

24.1 This functionality remains to support existing applications. New applications should use `APEX_AUTOMATION.TERMINATE` instead. This procedure terminates a currently executing automation.

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation to terminate.

### `disable (procedure)`

```plsql
procedure disable(
    p_application_id in number   default wwv_flow.g_flow_id,
    p_static_id      in varchar2 );
```

This procedure stops the automation from executing automatically.

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation to disable.

### `enable (procedure)`

```plsql
procedure enable(
    p_application_id in number   default wwv_flow.g_flow_id,
    p_static_id      in varchar2 );
```

This procedure enables the automation for normal execution.

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation to enable.

### `execute (procedure)`

```plsql
procedure execute(
    p_application_id     in number                        default wwv_flow.g_flow_id,
    p_static_id          in varchar2,
    p_run_in_background  in boolean );
```

Copyright (c) 2020, 2026, Oracle and/or its affiliates. The `APEX_AUTOMATION` package provides automated functionality to your environment. Automations are a sequential set of actions which are triggered by query results. Use automations to monitor data and…

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation to execute.
- `p_run_in_background`: if TRUE, synchronization will run in the background, as a one-time DBMS_SCHEDULER job

### `execute (procedure)`

```plsql
procedure execute(
    p_application_id in number                        default wwv_flow.g_flow_id,
    p_static_id      in varchar2,
    p_filters        in wwv_flow_exec_api.t_filters   default wwv_flow_exec_api.c_empty_filters,
    p_order_bys      in wwv_flow_exec_api.t_order_bys default wwv_flow_exec_api.c_empty_order_bys );
```

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation to execute.
- `p_filters`: Additional filters to apply to the automation query.
- `p_order_bys`: `ORDER BY` clauses to apply to the automation query.

### `execute (procedure)`

```plsql
procedure execute(
    p_application_id in number                        default wwv_flow.g_flow_id,
    p_static_id      in varchar2,
    p_query_context  in wwv_flow_exec_api.t_context );
```

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation to execute.
- `p_query_context`: The context to run the actions for the query.

### `exit (procedure)`

```plsql
procedure exit(
    p_log_message in varchar2 default null );
```

This procedure exits automation processing, including for remaining rows. Use this procedure in automation action code.

**Parameters**

- `p_log_message`: Message to write to the automation log.

### `get_last_run (function)`

```plsql
function get_last_run
    return timestamp with time zone;
```

This function returns the last run of the automation as a TIMESTAMP WITH TIME ZONE type. Use this function within automation action code or the automation query.

**Returns:** Timestamp of the previous automation run.

### `get_last_run_timestamp (function)`

```plsql
function get_last_run_timestamp(
    p_application_id in number   default wwv_flow.g_flow_id,
    p_static_id      in varchar2 )
    return timestamp with time zone;
```

This function retrieves information about the latest automation run.

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation to execute.

**Returns:** Timestamp of the last successful automation run.

### `get_scheduler_job_name (function)`

```plsql
function get_scheduler_job_name(
    p_application_id in number   default wwv_flow.g_flow_id,
    p_static_id      in varchar2 )
    return varchar2;
```

This function returns the name which will be used for the scheduler job when the automation executes.

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation.

**Returns:** the name of the the scheduler job which will be spawned to execute this automation.

### `is_running (function)`

```plsql
function is_running(
    p_application_id in number   default wwv_flow.g_flow_id,
    p_static_id      in varchar2 )
    return boolean;
```

This procedure determines whether a given automation is currently running.

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation.

**Returns:** `TRUE`, if the automation is currently running, false otherwise.

### `log_error (procedure)`

```plsql
procedure log_error (
    p_message in varchar2 );
```

This procedure writes a log entry with severity *ERROR* and is to be used within automation code.

**Parameters**

- `p_message`: Message to write to the automation log.

### `log_info (procedure)`

```plsql
procedure log_info (
    p_message in varchar2 );
```

This procedure writes a log entry with severity *INFO* and is to be used within automation code.

**Parameters**

- `p_message`: Message to write to the automation log.

### `log_warn (procedure)`

```plsql
procedure log_warn (
    p_message in varchar2 );
```

This procedure writes a log entry with severity *WARN* and is to be used within automation code.

**Parameters**

- `p_message`: Message to write to the automation log.

### `reschedule (procedure)`

```plsql
procedure reschedule (
    p_application_id in number                   default wwv_flow.g_flow_id,
    p_static_id      in varchar2,
    p_next_run_at    in timestamp with time zone default systimestamp );
```

This procedure sets the next scheduled execution date of a "polling" automation to now so that the main automation execution job executes the automation as soon as possible. If the automation is currently running, it will not be restarted.

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation to execute.
- `p_next_run_at`: Timestamp of the next automation run.

### `skip_current_row (procedure)`

```plsql
procedure skip_current_row(
    p_log_message in varchar2 default null );
```

This procedure skips processing of the current row and continues with the next one. Use this procedure in automation action code.

**Parameters**

- `p_log_message`: Message to write to the automation log.

### `terminate (procedure)`

```plsql
procedure terminate(
    p_application_id in number   default wwv_flow.g_flow_id,
    p_static_id      in varchar2 );
```

This procedure terminates a currently executing automation.

**Parameters**

- `p_application_id`: ID of the application which contains the automation.
- `p_static_id`: Static ID of the automation to terminate.
