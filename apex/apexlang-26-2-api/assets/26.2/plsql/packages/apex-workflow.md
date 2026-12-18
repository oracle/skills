# APEX_WORKFLOW

Source: `core/wwv_flow_workflow_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_WORKFLOW_API`.

The `APEX_WORKFLOW` package provides APIs for the management of Workflows in APEX. This package is part of the Oracle APEX Workflow functionality.

Full package contracts: [APEX_WORKFLOW](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_WORKFLOW.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `continue_activity (procedure)`

```plsql
procedure continue_activity(
    p_instance_id            in number,
    p_static_id              in varchar2,
    p_activity_params        in wwv_flow_global.vc_map,
    p_activity_status        in t_activity_status default c_activity_status_success);
```

**Parameters**

- `p_instance_id`: ID of the Workflow.
- `p_static_id`: Static ID of the activity.
- `p_activity_params`: The parameters returned as part of the activity execution. If these parameters correspond to workflow variables, the values of those variables will get updated with what is provided here, before the workflow continues…
- `p_activity_status`: The status of the activity (default: `SUCCESS`).

**Example**

```plsql
declare
l_activity_params wwv_flow_global.vc_map;
begin
l_activity_params('TASK_OUTCOME'):=  'APPROVED';
apex_workflow.continue_activity(
p_instance_id          => 1234,
p_static_id            => 'REQUEST_LEAVE_APPROVAL',
p_activity_params      => l_activity_params);
end;
```

### `continue_activity (procedure)`

```plsql
procedure continue_activity(
    p_instance_id            in number,
    p_activity_instance_id   in number,
    p_activity_params        in wwv_flow_global.vc_map,
    p_activity_status        in t_activity_status default c_activity_status_success);
```

**Parameters**

- `p_instance_id`: ID of the Workflow.
- `p_activity_instance_id`: ID of the activity instance.
- `p_activity_params`: The parameters returned as part of the activity execution. If these parameters correspond to Workflow variables, the values of those variables will get updated with what is provided here, before the workflow continues…
- `p_activity_status`: The status of the activity (default: `SUCCESS`).

**Example**

```plsql
declare
l_activity_params wwv_flow_global.vc_map;
begin
l_activity_params('TASK_OUTCOME'):=  'APPROVED';
apex_workflow.continue_activity(
p_instance_id          => 1234,
p_activity_instance_id => 1,
p_activity_params      => l_activity_params);
end;
```

### `delete_workflows (procedure)`

```plsql
procedure delete_workflows(
    p_application_id         in number              default wwv_flow.g_flow_id,
    p_static_id              in varchar2            default null,
    p_states                 in wwv_flow_t_varchar2 default null,
    p_include_all_versions   in boolean             default false);
```

This procedure removes workflow instances for a given application. Note: This procedure should invoked with caution and only as a data clean-up measure.

**Parameters**

- `p_application_id`: The application ID. Defaults to the the currently running application.
- `p_static_id`: Static ID of the workflow. If omitted, the deletion applies to all workflows in the application
- `p_states`: (Optional) State(s) of the workflow instances. If provided, only those workflow instances which belong to the specified state(s), will be deleted
- `p_include_all_versions`: If false, only instances created from Inactive workflow versions will be deleted . Default is false.

**Example**

```plsql
begin
apex_workflow.delete_workflows(
p_application_id => 100,
p_states         => apex_t_varchar2(apex_workflow.c_state_faulted, apex_workflow.c_state_terminated),
p_include_all_versions=> true);
end;
```

### `get_lov_activity_state (function)`

```plsql
function get_lov_activity_state
return wwv_flow_t_temp_lov_data;
```

This function gets the list of value data for the Activity instance attribute state.

**Returns:** A table of `apex_t_temp_lov_data`.

**Example**

```plsql
select disp,
val
from table ( apex_workflow.get_lov_activity_state )
```

### `get_lov_workflow_state (function)`

```plsql
function get_lov_workflow_state
return wwv_flow_t_temp_lov_data;
```

This function gets the list of value data for the Workflow instance attribute state.

**Returns:** A table of `apex_t_temp_lov_data`.

**Example**

```plsql
select disp,
val
from table ( apex_workflow.get_lov_workflow_state );
```

### `get_next_purge_timestamp (function)`

```plsql
function get_next_purge_timestamp
return timestamp with time zone;
```

This function retrieves the timestamp of the next purge.

**Returns:** The timestamp of the next purge.

**Example**

```plsql
declare
l_next_purge_job_ts timestamp with time zone;
begin
l_next_purge_job_ts := apex_workflow.get_next_purge_timestamp();
end;
```

### `get_variable_clob_value (function)`

```plsql
function get_variable_clob_value(
    p_instance_id            in number,
    p_variable_static_id     in varchar2)
return clob;
```

This function gets the `CLOB` value of a workflow variable. It will return the `VARCHAR2` value if the data type of the variable is `VARCHAR2`. It will return `NULL` if the variable is not of `CLOB` or `VARCHAR2` datatype.

**Parameters**

- `p_instance_id`: ID of the Workflow.
- `p_variable_static_id`: Static ID of the variable.

**Returns:** `CLOB`

### `get_variable_value (function)`

```plsql
function get_variable_value(
    p_instance_id            in number,
    p_variable_static_id     in varchar2,
    p_raise                  in boolean     default false)
return varchar2;
```

This function gets the string value of a Workflow variable. If the Workflow variable has a format mask set, the same format mask will be applied to the value being returned. If the workflow variable is of `CLOB` data type and the data length exceeds the…

**Parameters**

- `p_instance_id`: ID of the Workflow.
- `p_variable_static_id`: Static ID of the variable.
- `p_raise`: If `TRUE`, an exception is raised if `CLOB` data exceeds the maximum length of `VARCHAR2`. Default `FALSE`.

**Returns:** `VARCHAR2`

### `get_workflows (function)`

```plsql
function get_workflows (
    p_context            in varchar2 default wwv_flow_workflow_api.c_context_my_workflows,
    p_user               in varchar2 default wwv_flow_security.g_user,
    p_workflow_id        in number   default null,
    p_application_id     in number   default null )
return wwv_flow_t_workflow_instances pipelined;
```

This function gets the workflows of a user depending on the given context. Note: The function will only return data in the context of a valid Oracle APEX session. It returns no data in SQL Workshop.

**Parameters**

- `p_context`: The list context. Default is `MY_WORKFLOWS`.
- `p_user`: The user to check for. Default is the logged-in user. Needs `p_context` set to `MY_WORKFLOWS`, `ADMIN_WORKFLOWS` or `INITIATED_BY_ME`.
- `p_workflow_id`: Filter for a workflow ID instead of a user. Default is `NULL`. Needs `p_context` set to `SINGLE_WORKFLOW`.
- `p_application_id`: Filter for an application. Default is `NULL` (all applications).

**Returns:** A table of workflows (type `apex_t_workflow_instances`) containing the following columns: |Column Name |Data Type | |-- |-- | |badge_css_classes |varchar2(255) | |badge_state |varchar2(255) | |badge_text |varchar2(255) | |created_ago…

**Example**

```plsql
select *
from table ( apex_workflow.get_workflows (
p_context => 'MY_WORKFLOWS' ) )
```

### `get_workflow_state (function)`

```plsql
function get_workflow_state(
    p_instance_id            in number)
return t_workflow_state;
```

This function gets the current state of the Workflow.

**Parameters**

- `p_instance_id`: ID of the Workflow.

**Returns:** t_workflow_state

### `is_admin (function)`

```plsql
function is_admin(
    p_user           in varchar2 default wwv_flow_security.g_user,
    p_application_id in number   default null)
return boolean;
```

This function checks whether the given user is a business administrator for at least one Workflow in the given application.

**Parameters**

- `p_user`: The user to check for. Default is the logged-in user.
- `p_application_id`: The application to check for. The default behavior is to check against all applications in the workspace.

**Returns:** `TRUE`, if the user given by `p_user` is defined as a Business Admin for at least one workflow in the given application. `FALSE` otherwise.

**Example**

```plsql
declare
l_is_business_admin boolean;
begin
l_is_admin := apex_workflow.is_admin(
p_user => 'STIGER'
);
if l_is_admin then
dbms_output.put_line('STIGER is a Business Administrator!');
end if;
end;
```

### `is_allowed (function)`

```plsql
function is_allowed(
    p_instance_id            in number,
    p_operation              in wwv_flow_workflow_api.t_workflow_operation,
    p_user                   in varchar2 default wwv_flow_security.g_user)
return boolean;
```

This function checks whether the given user is allowed to perform a certain operation on a Workflow.

**Parameters**

- `p_instance_id`: The Workflow Id.
- `p_operation`: The operation to check.
- `p_user`: The user to check for. Default is the logged-in user.

**Returns:** `TRUE`, if the user given by `p_user` is allowed to perform the operation given by `p_operation`. `FALSE` otherwise.

### `is_of_participant_type (function)`

```plsql
function is_of_participant_type(
    p_instance_id            in number,
    p_participant_type       in t_workflow_participant_type,
    p_user                   in varchar2)
return boolean;
```

This function checks whether the given user is of a certain participant type for a Workflow.

**Parameters**

- `p_instance_id`: The Workflow Id.
- `p_participant_type`: The participant type.
- `p_user`: The user to check for.

**Returns:** `TRUE` if the user given by `p_user` is a participant of given participant type for a given workflow. `FALSE` otherwise.

### `migrate_instance (procedure)`

```plsql
procedure migrate_instance(
    p_instance_id                  in number,
    p_workflow_variables           in t_workflow_parameters     default c_empty_workflow_parameters,
    p_workflow_parameters          in t_workflow_parameters     default c_empty_workflow_parameters,
    p_resume_activity_static_id    in varchar2                  default null,
    p_continue_workflow            in boolean                   default false);
```

Migrate Workflow instance to a newer workflow version.

### `refresh_participants (procedure)`

```plsql
procedure refresh_participants(
    p_instance_id    in number);
```

This procedure refreshes the participants for the given Workflow instance.

**Parameters**

- `p_instance_id`: The Workflow Id.

**Example**

```plsql
begin
apex_workflow.refresh_participants(
p_instance_id         => 1234
);
end;
```

### `remove_development_instances (procedure)`

```plsql
procedure remove_development_instances(
    p_application_id         in number   default wwv_flow.g_flow_id,
    p_static_id              in varchar2 default null);
```

This procedure removes Workflow instances created in DEV mode. It can be used by a developer to remove any Workflow instances that have been started from App Builder in DEV mode.

**Parameters**

- `p_application_id`: The application ID. Defaults to the the currently running application.
- `p_static_id`: Static ID of the workflow. If omitted, it removes all development Workflow instances of the application.

**Example**

```plsql
begin
apex_workflow.remove_development_instances(
p_application_id => 100);
end;
```

### `resume (procedure)`

```plsql
procedure resume(
    p_instance_id            in number,
    p_activity_static_id     in varchar2 default null);
```

This procedure resumes a Workflow. Only suspended Workflow Instances can be resumed.

**Parameters**

- `p_instance_id`: ID of the Workflow.
- `p_activity_static_id`: Static ID of the Activity to resume the Workflow or null if to resume at current activity.

### `retry (procedure)`

```plsql
procedure retry(
    p_instance_id            in number);
```

This procedure retries a Workflow.

**Parameters**

- `p_instance_id`: ID of the Workflow.

### `set_activity_due_date (procedure)`

```plsql
procedure set_activity_due_date(
    p_instance_id            in number,
    p_activity_static_id     in varchar2,
    p_due_date               in timestamp with time zone);
```

Sets the due date of an activity instance. To change the due date of an activity instance, the workflow instance must be in a faulted or suspended state.

### `set_log_level (procedure)`

```plsql
procedure set_log_level(
    p_instance_id            in number,
    p_debug_level            in wwv_flow_debug_api.t_log_level);
```

This procedure sets the debug log level for the Workflow instance. When set, this overrides the debug log level settings for the Workflow version. Available values: 1 - apex_debug.c_log_level_error 2 - apex_debug.c_log_level_warn 4 -…

**Parameters**

- `p_instance_id`: ID of the Workflow.
- `p_debug_level`: The debug level to use.

**Example**

```plsql
begin
apex_workflow.set_log_level (
p_instance_id    =>  1,
p_debug_level    =>  apex_debug.c_log_level_app_trace);
end;
```

### `start_workflow (function)`

```plsql
function start_workflow(
    p_application_id         in number                          default wwv_flow.g_flow_id,
    p_static_id              in varchar2,
    p_parameters             in t_workflow_parameters           default c_empty_workflow_parameters,
    p_initiator              in varchar2                        default null,
    p_detail_pk              in varchar2                        default null,
    p_debug_level            in wwv_flow_debug_api.t_log_level  default null)
return number;
```

This function starts a new Workflow given the Workflow definition ID.

**Parameters**

- `p_application_id`: The ID of the application that creates the Workflow.
- `p_static_id`: The static ID of the Workflow definition.
- `p_parameters`: (Optional) Workflow parameters.
- `p_initiator`: (Optional) Initiator information for the workflow.
- `p_detail_pk`: (Optional) Detail Primary Key.
- `p_debug_level`: (Optional) Debug log level for the Workflow Instance being started.

**Returns:** The ID of the newly started workflow.

### `suspend (procedure)`

```plsql
procedure suspend(
    p_instance_id            in number);
```

This procedure suspends a Workflow. Only Active or Faulted Workflow instances can be suspended.

**Parameters**

- `p_instance_id`: ID of the Workflow.

**Example**

```plsql
begin
apex_workflow.suspend(
p_instance_id => 1234);
end;
```

### `terminate (procedure)`

```plsql
procedure terminate(
    p_instance_id            in number);
```

This procedure terminates a Workflow. Only Active, Suspended, or Faulted Workflow instances can be terminated.

**Parameters**

- `p_instance_id`: ID of the Workflow.

**Example**

```plsql
begin
apex_workflow.terminate(
p_instance_id => 1234);
end;
```

### `terminate_faulted_workflows (procedure)`

```plsql
procedure terminate_faulted_workflows(
    p_application_id         in number);
```

This procedure terminates all faulted workflow instances for an application.

**Parameters**

- `p_application_id`: ID of the Application.

### `update_variables (procedure)`

```plsql
procedure update_variables(
    p_instance_id            in number,
    p_changed_params         in t_workflow_parameters);
```

This procedure updates Workflow variables of the workflow instance. If the Workflow variable has a format mask set, the same mask is applied to the value being passed here.

**Parameters**

- `p_instance_id`: ID of the Workflow.
- `p_changed_params`: Table of workflow variables to be updated.

**Example**

```plsql
begin
apex_workflow.update_variables(
p_instance_id => 1234,
p_changed_params => apex_workflow.t_workflow_parameters(
1 => apex_workflow.t_workflow_parameter(static_id => 'NEW_SALARY', string_value => '2,560.50')));
end;
```
