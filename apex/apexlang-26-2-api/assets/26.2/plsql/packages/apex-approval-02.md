# APEX_APPROVAL / APEX_HUMAN_TASK routines, part 2

[API index](./apex-approval.md) · Source `core/wwv_flow_approval_api.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_APPROVAL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_APPROVAL.html), [APEX_HUMAN_TASK](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_HUMAN_TASK.html).

### `set_initiator_can_complete (procedure)`

```plsql
procedure set_initiator_can_complete(
    p_task_id                 in number,
    p_initiator_can_complete  in boolean);
```

This procedure specifies, whether a Task can be completed by the initiator. It updates the `initiator_can _complete` attribute of a task. The task can not be `COMPLETED` or `ERRORED`. Only a user who is a Business Administrator for the task can invoke this…

**Parameters**

- `p_task_id`: The Task ID.
- `p_initiator_can_complete`: `TRUE` if the initiator is allowed to also approve or reject the task, `FALSE` otherwise.

**Example**

```plsql
begin
apex_human_task.set_initiator_can_complete(
p_task_id                => 1234,
p_initiator_can_complete => true
);
end;
```

### `set_task_due (procedure)`

```plsql
procedure set_task_due(
    p_task_id                in number,
    p_due_date               in timestamp with time zone);
```

This procedure sets the due date of a task and can be invoked by the Business Administrator to update the due date of the task. This API cannot be invoked for a task that is `EXPIRED`, `ERRORED`, `COMPLETED` or `CANCELLED`. The due date needs to be in the…

**Parameters**

- `p_task_id`: The Task ID.
- `p_due_date`: The new due date of the Task.

**Example**

```plsql
begin
apex_human_task.set_task_due(
p_task_id  => 1234,
p_due_date => sysdate+20
);
end;
```

### `set_task_outcome (procedure)`

```plsql
procedure set_task_outcome(
    p_task_id                in number,
    p_outcome                in t_task_outcome );
```

This procedure sets the outcome of an Action Task. Setting an Action Task outcome is a separate event from completing the task, so task-definition actions can be attached to the outcome change.

**Parameters**

- `p_task_id`: The Task ID.
- `p_outcome`: The outcome of the Action Task.

**Example**

```plsql
begin
apex_human_task.set_task_outcome(
p_task_id => 1234,
p_outcome => 'ESCALATED'
);
end;
```

### `set_task_parameter_values (procedure)`

```plsql
procedure set_task_parameter_values(
    p_task_id                in number,
    p_parameters             in t_task_parameters,
    p_raise_error            in boolean default true);
```

This procedure updates the parameter(s) of a Task.

**Parameters**

- `p_task_id`: The Task ID.
- `p_parameters`: The list of changed parameters.
- `p_raise_error`: When set to `FALSE`, the API will ignore any exceptions raised if the list contains one or more incorrect parameter static ids or parameters that are not marked as updatable in the Task Definition. The API will update…

**Example**

```plsql
begin
apex_human_task.set_task_parameter_values(
p_task_id            => 1234,
p_parameters         => apex_human_task.t_task_parameters(
1 => apex_human_task.t_task_parameter(static_id => 'REQ_DATE', string_value => sysdate+10),
3 => apex_human_task.t_task_parameter(static_id => 'REQ_AMOUNT', string_value => l_req_amount));
end;
```

### `set_task_priority (procedure)`

```plsql
procedure set_task_priority(
    p_task_id                in number,
    p_priority               in integer);
```

This procedure sets the priority of a task. It updates the priority of a task. The task can not be `COMPLETED` or `ERRORED`. Only a user who is either a Business Administrator for the task or is the Initiator of the task can invoke this procedure.

**Parameters**

- `p_task_id`: The Task ID.
- `p_priority`: The task priority (between 1 and 5, 1 being the highest).

**Example**

```plsql
begin
apex_human_task.set_task_priority(
p_task_id  => 1234,
p_priority => apex_human_task.c_task_priority_highest
);
end;
```

### `submit_information (procedure)`

```plsql
procedure submit_information(
    p_task_id                in number,
    p_text                   in varchar2);
```

This procedure submits information for a task. The Initiator of a Task can submit additional information regarding a Task for which information has been requested. For example, a travel approver might need the airlines details from the Initiator. The…

**Parameters**

- `p_task_id`: The Task ID.
- `p_text`: Text containing the information submitted.

**Example**

```plsql
begin
apex_human_task.submit_information(
p_task_id => 1234,
p_text    => 'The flight PNR is PN1234'
);
end;
```
