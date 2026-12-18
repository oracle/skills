# APEX_BACKGROUND_PROCESS

Source: `core/wwv_flow_process_bg_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_PROCESS_BG_API`.

Background Execution of Page Processes: public API

Full package contracts: [APEX_BACKGROUND_PROCESS](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_BACKGROUND_PROCESS.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `abort (procedure), deprecated`

```plsql
procedure abort(
    p_application_id     in number default wwv_flow.g_flow_id,
    p_process_id         in number );
```

### `abort (procedure), deprecated`

```plsql
procedure abort(
    p_application_id     in number default wwv_flow.g_flow_id,
    p_execution_id       in number );
```

### `get_current_execution (function)`

```plsql
function get_current_execution
    return t_execution;
```

This function returns the status of the current execution. This function is called from within the background process to get its own execution ID. If the function is NOT called from a page process running in the background, an empty record is returned.

**Returns:** `t_execution` record, with status information for the current execution

### `get_execution (function)`

```plsql
function get_execution(
    p_application_id     in number default wwv_flow.g_flow_id,
    p_execution_id       in number )
    return t_execution;
```

This function returns the current status of a specific execution ID.

**Parameters**

- `p_application_id`: ID of the application containing the process.
- `p_execution_id`: ID of the execution to get status for.

**Returns:** `t_execution` record, with current status information for this execution.

### `set_progress (procedure)`

```plsql
procedure set_progress(
    p_totalwork in number default null,
    p_sofar     in number );
```

This procedure sets progress of an execution. This procedure must be called from within PL/SQL code. Use the `GET_EXECUTION` function to retrieve information.

**Parameters**

- `p_totalwork`: Total units of work to be processed by the background process.
- `p_sofar`: Units of work being processed so far.

### `set_status (procedure)`

```plsql
procedure set_status(
    p_message   in varchar2 );
```

This procedure sets status for an execution chain. This procedure must be called from within PL/SQL code. Use the `GET_EXECUTION` function to retrieve status messages.

**Parameters**

- `p_message`: Current status message for the execution chain.

### `terminate (procedure)`

```plsql
procedure terminate(
    p_application_id     in number default wwv_flow.g_flow_id,
    p_process_id         in number );
```

**Parameters**

- `p_application_id`: ID of the application containing the process.
- `p_process_id`: ID of the execution chain to terminate executions for.

### `terminate (procedure)`

```plsql
procedure terminate(
    p_application_id     in number default wwv_flow.g_flow_id,
    p_execution_id       in number );
```

**Parameters**

- `p_application_id`: ID of the application containing the process.
- `p_execution_id`: ID of the execution to terminate.
