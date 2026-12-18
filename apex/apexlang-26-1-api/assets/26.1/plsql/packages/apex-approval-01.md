# APEX_APPROVAL / APEX_HUMAN_TASK routines, part 1

[API index](./apex-approval.md) · Source `core/wwv_flow_approval_api.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_APPROVAL](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_APPROVAL.html), [APEX_HUMAN_TASK](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_HUMAN_TASK.html).

### `add_task_comment (procedure)`

```plsql
procedure add_task_comment(
    p_task_id                in number,
    p_text                   in varchar2);
```

This procedure adds a comment to a task. Any potential owner or business administrator of a Task can add comments to a Task. Comments are useful as additional information regarding a Task. For example, a manager might add her notes to a Task she's working on…

**Parameters**

- `p_task_id`: The Task Id.
- `p_text`: The comment text.

**Example**

```plsql
begin
add_task_comment(
p_task_id => 1234,
p_text    => 'Please review and approve'
);
end;
```

### `add_task_potential_owner (procedure)`

```plsql
procedure add_task_potential_owner(
    p_task_id                in number,
    p_potential_owner        in varchar2,
    p_identity_type          in t_task_identity_type default c_task_identity_type_user);
```

This procedure adds a new potential owner to a task. Only a Business Administrator for the task can invoke this procedure. The procedure throws an error if the task is in `COMPLETED` or `ERRORED` state. Note: As of this release, the only supported identity type is `USER`. Additional options will be added in a future…

**Parameters**

- `p_task_id`: The Task ID.
- `p_potential_owner`: The potential owner.
- `p_identity_type`: The identity type of the potential owner, default is 'USER'.

**Example**

```plsql
begin
apex_human_task.add_task_potential_owner(
p_task_id         => 1234,
p_potential_owner => 'STIGER'
);
end;
```

### `add_to_history (procedure)`

```plsql
procedure add_to_history (
    p_message in varchar2 );
```

This procedure adds a log entry into the Task history and is to be used within Task action code.

**Parameters**

- `p_message`: Message to add into to the Task history.

**Example**

```plsql
begin
apex_human_task.add_to_history(
p_message => 'Approved leave for employee with empno: ' || :EMPNO );
my_logic_package.update_emp_leave_balance(
p_empno        => :EMPNO,
p_no_of_days   => :NO_OF_DAYS);
end;
```

### `approve_task (procedure)`

```plsql
procedure approve_task(
    p_task_id                in number,
    p_autoclaim              in boolean default false );
```

This procedure approves a Task. Only the potential owner or actual owner of the task can invoke this procedure. This procedure moves the state of the Task to `COMPLETED` and sets the outcome of the Task to `APPROVED`. This is a convenience procedure and…

**Parameters**

- `p_task_id`: The Task Id.
- `p_autoclaim`: If Task is in state `UNASSIGNED`, then claim the task implicitly.

**Example**

```plsql
begin
apex_human_task.approve_task(
p_task_id => 1234
);
end;
```

### `cancel_task (procedure)`

```plsql
procedure cancel_task(
    p_task_id                in number);
```

This procedure cancels the Task by setting the Task to state `CANCELLED`. Only the Initiator or the Business Administrator of the Task can invoke this procedure. Only tasks which are not in `COMPLETED` or `ERRORED` state can be canceled. Canceling a task is…

**Parameters**

- `p_task_id`: The Task ID.

**Example**

```plsql
begin
apex_human_task.cancel_task(
p_task_id => 1234
);
end;
```

### `claim_task (procedure)`

```plsql
procedure claim_task(
    p_task_id                in number);
```

This procedure claims responsibility for a task. A task can be claimed by potential owners of the Task. A Task must be in `UNASSIGNED` state to claim it. Once the task is claimed by a user, the Task transitions to `ASSIGNED` state and the actual owner of the…

**Parameters**

- `p_task_id`: The Task ID.

**Example**

```plsql
begin
apex_human_task.claim_task(
p_task_id => 1234
);
end;
```

### `complete_task (procedure)`

```plsql
procedure complete_task(
    p_task_id                in number,
    p_outcome                in t_task_outcome default null,
    p_autoclaim              in boolean default false );
```

This procedure completes a task with an optional outcome. Tasks in `ASSIGNED` state might be completed with an outcome. This operation transitions the Task from `ASSIGNED` state to `COMPLETED` state. Once a Task is in `COMPLETED` state, it is subject for…

**Parameters**

- `p_task_id`: The Task ID.
- `p_outcome`: The outcome of the Task (for Approval Tasks).
- `p_autoclaim`: If Task is in state `UNASSIGNED`, then claim the task implicitly.

**Example**

```plsql
begin
apex_human_task.complete_task(
p_task_id => 1234,
p_outcome => apex_human_task.c_task_outcome_approved
);
end;
```

### `create_task (function)`

```plsql
function create_task(
    p_application_id         in number                   default wwv_flow.g_flow_id,
    p_task_def_static_id     in varchar2,
    p_subject                in varchar2                 default null,
    p_parameters             in t_task_parameters        default c_empty_task_parameters,
    p_priority               in integer                  default null,
    p_initiator              in varchar2                 default null,
    p_initiator_can_complete in boolean                  default null,
    p_detail_pk              in varchar2                 default null,
    p_due_date               in timestamp with time zone default null)
return number;
```

This function creates a new task. A new Task (Instance) is created. Depending on the task definition participant setting, the Task is set to state `UNASSIGNED` or `ASSIGNED`. If the task definition has a single potential owner, the Task is set to `ASSIGNED`.…

**Parameters**

- `p_application_id`: The application ID that creates the Task.
- `p_task_def_static_id`: The Task Definition static ID.
- `p_subject`: The subject (expression of the Task).
- `p_parameters`: The task parameters.
- `p_priority`: (Optional) A task priority, default is `NULL`. If no priority is provided, uses the priority set in the corresponding task definition.
- `p_initiator`: (Optional) An initiator information for the task.
- `p_initiator_can_complete`: (Optional) Can the Initiator of a task complete the task, default `NULL`. If this parameter is not specified, the value of the corresponding task definition will be used.
- `p_detail_pk`: (Optional) A primary key value for the task details.
- `p_due_date`: (Optional) Page Item representing the Due Date of the Task. When specified, this value overrides the Due Date provided in the Task Definition this Task is based on.

**Returns:** Returns the ID of the newly created task.

### `delegate_task (procedure)`

```plsql
procedure delegate_task(
    p_task_id                in number,
    p_to_user                in varchar2);
```

This procedure assigns the task to one potential owner and sets the task state to `ASSIGNED`. Either the current owner of the task (the user to whom the task is currently assigned) or the Business Administrator of the task can perform this operation.

**Parameters**

- `p_task_id`: The Task Id.
- `p_to_user`: A (user) participant

**Example**

```plsql
begin
apex_human_task.delegate_task(
p_task_id            => 1234,
p_to_user            => 'STIGER'
);
end;
```

### `delete_tasks (procedure)`

```plsql
procedure delete_tasks(
    p_application_id         in number              default wwv_flow.g_flow_id,
    p_static_id              in varchar2            default null,
    p_states                 in wwv_flow_t_varchar2 default null,
    p_include_workflow_tasks in boolean               default false);
```

This procedure removes human task instances for a given application. If p_include_workflow_tasks flag is not set, only those instances that are not created through a workflow will be deleted. If the p_include_workflow_tasks flag is true, all human task… Note: This procedure should invoked with caution and only as a…

**Parameters**

- `p_application_id`: The application ID. Defaults to the the currently running application.
- `p_static_id`: Static ID of the task definition. If omitted, the deletion applies to task instances for all task definitions in the application
- `p_states`: (Optional) State(s) of the task instances. If provided, only those task instances which belong to the specified state(s), will be deleted
- `p_include_workflow_tasks`: If true, those human task instances that are created through workflow will also be deleted. Default is false.

**Example**

```plsql
begin
apex_human_task.delete_tasks(
p_application_id         => 100,
p_states                 => apex_t_varchar2(apex_human_task.c_task_state_cancelled, apex_human_task.c_task_state_errored),
p_include_workflow_tasks => true);
end;
```

### `exclude_potential_owner (procedure)`

```plsql
procedure exclude_potential_owner(
    p_task_id                in number,
    p_potential_owner        in varchar2);
```

This procedure excludes a new potential owner to a task. Only a Business Administrator for the task can invoke this procedure. The procedure throws an error if the task is in `COMPLETED` or `ERRORED` state.

**Parameters**

- `p_task_id`: The Task ID.
- `p_potential_owner`: The potential owner.

**Example**

```plsql
begin
apex_human_task.exclude_potential_owner(
p_task_id         => 1234,
p_potential_owner => 'STIGER'
);
end;
```

### `get_lov_priority (function)`

```plsql
function get_lov_priority
return wwv_flow_t_temp_lov_data;
```

This function gets the list of values data for the task attribute priority.

**Returns:** Returns a table of `apex_t_temp_lov_data`.

**Example**

```plsql
select disp,
val
from table ( apex_human_task.get_lov_priority );
```

### `get_lov_state (function)`

```plsql
function get_lov_state
return wwv_flow_t_temp_lov_data;
```

This function gets the list of values data for the task attribute state.

**Returns:** Returns a table of `apex_t_temp_lov_data`.

**Example**

```plsql
select disp,
val
from table ( apex_human_task.get_lov_state );
```

### `get_lov_type (function)`

```plsql
function get_lov_type
return wwv_flow_t_temp_lov_data;
```

This function gets the list of values data for the task attribute type.

**Returns:** Returns a table of `apex_t_temp_lov_data`.

**Example**

```plsql
select disp,
val
from table ( apex_human_task.get_lov_type )
```

### `get_next_purge_timestamp (function)`

```plsql
function get_next_purge_timestamp
return timestamp with time zone;
```

This function gets the timestamp of the next Purge run.

**Example**

```plsql
declare
l_next_purge_job_ts timestamp with time zone;
begin
l_next_purge_job_ts := apex_human_task.get_next_purge_timestamp();
end;
```

### `get_tasks (function)`

```plsql
function get_tasks (
    p_context            in varchar2 default wwv_flow_approval_api.c_context_my_tasks,
    p_user               in varchar2 default wwv_flow_security.g_user,
    p_task_id            in number   default null,
    p_application_id     in number   default null,
    p_show_expired_tasks in varchar2 default 'N')
return wwv_flow_t_approval_tasks pipelined;
```

Get the Tasks of a user depending on the given context. Context can be one of the following: + `MY_TASKS` - Returns all Tasks of which the user calling the function is either the Owner or one of the Potential Owners of the task. + `ADMIN_TASKS` - Returns all… Note: The function will only return data in the context of…

**Parameters**

- `p_context`: The list context. Default is `MY_TASKS`.
- `p_user`: The user to check for. Default is the logged-in user. Needs `p_context` set to `MY_TASKS`, `ADMIN_TASKS` or `INITIATED_BY_ME`.
- `p_task_id`: Filter for a Task ID instead of a user. Default is `NULL`. Needs p_context set to `SINGLE_TASK`.
- `p_application_id`: Filter for an application. Default is `NULL` (all applications).
- `p_show_expired_tasks`: If set to `Y` the tasks returned include tasks which are in `EXPIRED` state. Default is `N` (no).

**Returns:** Returns a table of tasks (type `apex_t_approval_tasks`).

**Example**

```plsql
select *
from table ( apex_human_task.get_tasks ( p_context => 'MY_TASKS' ) )
```

### `get_task_delegates (function)`

```plsql
function get_task_delegates (
    p_task_id in number )
return wwv_flow_t_temp_lov_data pipelined;
```

This function gets the potential new Owners of a Task. The actual Owner is excluded from the list. Note: This function only returns data in the context of a valid Oracle APEX session. It returns no data in SQL Workshop.

**Parameters**

- `p_task_id`: The task ID.

**Returns:** Returns a table of `apex_t_temp_lov_data`.

**Example**

```plsql
select disp,
val
from table ( apex_human_task.get_task_delegates ( p_task_id => 1234 ) );
```

### `get_task_history (function)`

```plsql
function get_task_history (
    p_task_id        in number,
    p_include_all    in varchar2 default 'N' )
return wwv_flow_t_approval_log_table pipelined;
```

This function gets the approval log for a task. Note: The function will only return data in the context of a valid APEX session. It returns no data in SQL Workshop.

**Parameters**

- `p_task_id`: The task ID.
- `p_include_all`: If set to `Y`, the history of all tasks linked to the task with the given Task ID is shown. This includes prior Tasks that have been expired. Since Oracle APEX release 22.2, this includes prior Tasks that have been…

**Returns:** Returns a table of approval log entries (type `apex_t_approval_log_table`)

**Example**

```plsql
select *
from table ( apex_human_task.get_task_history ( p_task_id => 1234,
p_include_all => 'Y' ) )
```

### `get_task_parameter_old_value (function)`

```plsql
function get_task_parameter_old_value(
    p_task_id                in number,
    p_param_static_id        in varchar2,
    p_raise_error            in boolean   default true)
return varchar2;
```

This function gets the old value of a parameter of this task that was updated in the current session.

**Parameters**

- `p_task_id`: The Task ID.
- `p_param_static_id`: The static ID of the parameter.
- `p_raise_error`: Flag indicating whether an exception should be raised if the parameter is not found.

**Example**

```plsql
begin
return apex_human_task.get_task_parameter_old_value(
p_task_id            => 1234,
p_param_static_id    => 'REQ_AMOUNT',
p_raise_error        => false);
end;
```

### `get_task_parameter_value (function)`

```plsql
function get_task_parameter_value(
    p_task_id                in number,
    p_param_static_id        in varchar2,
    p_ignore_not_found       in boolean default false)
return varchar2;
```

This functions gets the value of a Task parameter. It can be used in SQL or PL/SQL to get the value of a Task parameter for a given task.

**Parameters**

- `p_task_id`: The Task ID.
- `p_param_static_id`: The static ID of the parameter.
- `p_ignore_not_found`: If set to `FALSE` (default) and no data is found, a `no_data_found` exception will be raised. If set to `TRUE` and no data is found, `NULL` will be returned.

**Returns:** The Task parameter value for the given static id or `NULL`. Raises: NO_DATA_FOUND: In the case where `p_ignore_not_found` is set to `FALSE` and no data is being found (for example, if the parameter of the given name doesn't exist).

**Example**

```plsql
declare
l_req_item varchar2(100);
begin
l_req_item := apex_human_task.get_task_parameter_value(
p_task_id         => 1234,
p_param_static_id => 'REQ_ITEM'
);
dbms_output.put_line('Parameter REQ_ITEM of task 1234 has value ' || l_req_item);
end;
```

### `get_task_priorities (function)`

```plsql
function get_task_priorities (
    p_task_id in number )
return wwv_flow_t_temp_lov_data pipelined;
```

This function gets the potential new priorities of a Task. The actual priority is excluded from the list. Note: This function only returns data in the context of a valid Oracle APEX session. It returns no data in SQL Workshop.

**Parameters**

- `p_task_id`: The task ID.

**Returns:** Returns a table of `apex_t_temp_lov_data`.

**Example**

```plsql
select disp,
val
from table ( apex_human_task.get_task_priorities ( p_task_id => 1234 ) );
```

### `handle_task_deadlines (procedure)`

```plsql
procedure handle_task_deadlines;
```

This procedure handles Task Deadlines for all Tasks in the current Workspace. ! In Oracle APEX 22.2, there is a Background Job that performs this work every ! hour. A background Job performs this work every hour. Developers can use this API for testing of…

**Example**

```plsql
begin
apex_human_task.handle_task_deadlines
end;
```

### `has_task_param_changed (function)`

```plsql
function has_task_param_changed(
             p_task_id                in number,
             p_param_static_id        in varchar2)
return boolean;
```

This function checks if the value of this Task Parameter has been modified in the current session. Returns `NULL` if the parameter does not exist.

**Parameters**

- `p_task_id`: The Task ID.
- `p_param_static_id`: The static ID of the parameter.

**Example**

```plsql
begin
return apex_human_task.has_task_param_changed(
p_task_id         => 1234,
p_param_static_id => 'REQ_AMOUNT'
);
end;
```

### `is_allowed (function)`

```plsql
function is_allowed(
    p_task_id                in number,
    p_operation              in wwv_flow_approval_api.t_task_operation,
    p_user                   in varchar2 default wwv_flow_security.g_user,
    p_new_participant        in varchar2 default null)
return boolean;
```

This function checks whether the given user is allowed to perform a certain operation on a Task.

**Parameters**

- `p_task_id`: The Task ID.
- `p_operation`: The operation to check (see constants `c_task_op_<XXX>`).
- `p_user`: The user to check for. Default is the logged-in user.
- `p_new_participant`: (Optional) The new assignee in case of an `DELEGATE_TASK` operation.

**Returns:** Returns `TRUE`, if the user given by `p_user` is allowed to perform the operation given by `p_operation`, `FALSE` otherwise.

### `is_business_admin (function)`

```plsql
function is_business_admin(
    p_user           in varchar2 default wwv_flow_security.g_user,
    p_application_id in number   default null)
return boolean;
```

This function checks whether the given user is a Business Administrator for at least one Task definition.

**Parameters**

- `p_user`: The user to check for. Default is the logged-in user.
- `p_application_id`: The application to check for. Default behavior: checks against all applications in the workspace.

**Returns:** Returns `TRUE`, if the user given by `p_user` is at least in one task definition configured as participant type `BUSINESS_ADMIN`, `FALSE` otherwise.

**Example**

```plsql
declare
l_is_business_admin boolean;
begin
l_is_business_admin := apex_human_task.is_business_admin(
p_user => 'STIGER'
);
if l_is_business_admin then
dbms_output.put_line('STIGER is a Business Administrator');
end if;
end;
```

### `is_of_participant_type (function)`

```plsql
function is_of_participant_type(
    p_task_id                in number,
    p_participant_type       in t_task_participant_type
                                default c_task_potential_owner,
    p_user                   in varchar2
                                default wwv_flow_security.g_user)
return boolean;
```

This function checks whether the given user is of a certain participant type for a Task.

**Parameters**

- `p_task_id`: The Task ID.
- `p_participant_type`: The participant type. Can be set to `POTENTIAL_OWNER` (default) or `BUSINESS_ADMIN`.
- `p_user`: The user to check for. Default is the logged-in user.

**Returns:** Returns `TRUE`, if the user given by `p_user` is a participant of given participant type for a given task, `FALSE` otherwise.

### `refresh_business_admins (procedure)`

```plsql
procedure refresh_business_admins(
    p_task_id            in number);
```

This procedure updates the business administrator of the task. This API cannot be invoked for tasks that are in `EXPIRED`, `ERRORED`, `COMPLETED` or `CANCELLED` state. Since 26.1

**Parameters**

- `p_task_id`: The Task ID. ~~~ begin apex_human_task.refresh_business_admins( p_task_id => 1234 ); end; ~~~

### `reject_task (procedure)`

```plsql
procedure reject_task(
    p_task_id                in number,
    p_autoclaim              in boolean default false );
```

This procedure rejects the task. Only a potential owner or the actual owner of the task can invoke this procedure. Moves the state of the Task to `COMPLETED` and sets the outcome of the Task to `REJECTED`. This is a convenience procedure and equivalent to…

**Parameters**

- `p_task_id`: The Task ID.
- `p_autoclaim`: If Task is in state `UNASSIGNED`, then claim the task implicitly.

**Example**

```plsql
begin
apex_human_task.reject_task(
p_task_id => 1234
);
end;
```

### `release_task (procedure)`

```plsql
procedure release_task(
    p_task_id                in number);
```

This procedure releases an `ASSIGNED` task from its current owner and sets the task to `UNASSIGNED` state. Only the current owner of the task can invoke this procedure.

**Parameters**

- `p_task_id`: The Task ID.

**Example**

```plsql
begin
apex_human_task.release_task(
p_task_id => 1234
);
end;
```

### `remove_potential_owner (procedure)`

```plsql
procedure remove_potential_owner(
    p_task_id                in number,
    p_potential_owner        in varchar2);
```

This procedure removes a potential owner of a task. An exception is raised, when the user to be removed is not an existing potential owner.

**Parameters**

- `p_task_id`: The Task ID.
- `p_potential_owner`: The potential owner.

**Example**

```plsql
begin
apex_human_task.remove_potential_owner(
p_task_id         => 1234,
p_potential_owner => 'STIGER'
);
end;
```

### `renew_task (function)`

```plsql
function renew_task(
    p_task_id                in number,
    p_priority               in integer default null,
    p_due_date               in timestamp with time zone)
return number;
```

This function reactivates `EXPIRED` or `ERRORED` tasks. Tasks that have been transitioned to state `EXPIRED` or `ERRORED` can be renewed by a Business Administrator. By renewing a Task, a new Task will be created with the given information from the given…

**Parameters**

- `p_task_id`: The Task Id.
- `p_priority`: The priority of the renewed Task
- `p_due_date`: The due date for the renewed Task

**Returns:** Returns the ID of the renewed task.

**Example**

```plsql
begin
apex_human_task.renew_task(
p_task_id            => 1234,
p_priority           => apex_human_task.c_task_priority_high,
p_due_date           => sysdate + 10
);
end;
```

### `request_more_information (procedure)`

```plsql
procedure request_more_information(
    p_task_id                in number,
    p_text                   in varchar2,
    p_to_user                in varchar2 default null);
```

This procedure requests more information for a task. The actual owner of a task can request additional information regarding a Task from the Initiator. If `p_to_user` is not `NULL`, the task will be reassigned to this user instead of the initiator of the…

**Parameters**

- `p_task_id`: The Task ID.
- `p_text`: Text describing the information requested.
- `p_to_user`: If specified, the task will be assigned to this user, otherwise the task is assigned to the initiator.

**Example**

```plsql
begin
apex_human_task.request_more_information(
p_task_id => 1234,
p_text    => 'Please provide the flight PNR for your travel.',
p_to_user => 'Majda'
);
end;
```
