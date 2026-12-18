# APEX_SHARED_COMPONENT

Source: `core/wwv_flow_shared_component_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_SHARED_COMPONENT_API`.

This package contains APIs to work with shared components.

Full package contracts: [APEX_SHARED_COMPONENT](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_SHARED_COMPONENT.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `publish (procedure)`

```plsql
procedure publish (
    p_component_type in t_component_type,
    p_component_id   in number );
```

This procedure publishes a component

**Parameters**

- `p_component_type`: Component type to publish
- `p_component_id`: Component ID to publish

**Example**

```plsql
begin
-- set the current workspace, only required when executing this API outside APEX environment
apex_util.set_workspace ( p_workspace => 'WORKSPACE_NAME' );
-- publish a List of Values
apex_shared_component.publish (
p_component_type => apex_shared_component.c_lov,
p_component_id   => 1234 );
commit;
end;
```

### `refresh (procedure)`

```plsql
procedure refresh (
    p_component_type in t_component_type,
    p_component_id   in number );
```

This procedure refreshes a component

**Parameters**

- `p_component_type`: Component type to refresh
- `p_component_id`: Component ID to refresh
