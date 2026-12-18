# APEX_ACL

Source: `core/wwv_flow_acl_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_ACL_API`.

The `APEX_ACL` package provides utilities that you can use when programming in the Oracle APEX environment related to application access control shared components. You can use the `APEX_ACL` package to add, remove, or…

Full package contracts: [APEX_ACL](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_ACL.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_user_role (procedure)`

```plsql
procedure add_user_role (
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2,
    p_role_id        in number );
```

Copyright (c) 2018, 2026, Oracle and/or its affiliates. The `APEX_ACL` package provides utilities that you can use when programming in the Oracle APEX environment related to application access control shared components. You can use the `APEX_ACL` package to…

**Parameters**

- `p_application_id`: The application ID for which you want to assign a role to a user. Defaults to the current application.
- `p_user_name`: The case-insensitive name of the application user to assign the role to.
- `p_role_id`: The ID of the role.

### `add_user_role (procedure)`

```plsql
procedure add_user_role (
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2,
    p_role_static_id in varchar2 );
```

**Parameters**

- `p_application_id`: The application ID for which you want to assign a role to a user. Defaults to the current application.
- `p_user_name`: The case-insensitive name of the application user to assign the role to.
- `p_role_static_id`: The case-insensitive name of the role static ID.

### `has_user_any_roles (function)`

```plsql
function has_user_any_roles (
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2 default wwv_flow.g_user )
    return boolean;
```

This function returns `TRUE` when the specified user is assigned to any application role. This function can be used to check if a user is permitted to access an application.

**Parameters**

- `p_application_id`: The application ID for which you want to check if a user is assigned to any application role. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user to check. Defaults to the current logged in user.

### `has_user_role (function)`

```plsql
function has_user_role (
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2 default wwv_flow.g_user,
    p_role_static_id in varchar2 )
    return boolean;
```

This function returns `TRUE` if the user is assigned to the specified role.

**Parameters**

- `p_application_id`: The application ID for which you want to check if a user is assigned to the specific role. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user to check. Defaults to the current logged in user.
- `p_role_static_id`: The case insensitive name of the role static ID.

### `is_role_removed_from_user (function)`

```plsql
function is_role_removed_from_user (
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2,
    p_role_static_id in varchar2,
    p_role_ids       in wwv_flow_t_number )
    return boolean;
```

This function is used to ensure that a user cannot remove a role (identified by p_role_static_id) from himself.

**Parameters**

- `p_application_id`: The application ID for which you want to check if a specific role is removed from the list of roles from a user. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user to check. Defaults to the current logged in user.
- `p_role_static_id`: The case insensitive name of the role static ID to check if it is removed.
- `p_role_ids`: The array of NUMBER type new role IDs the user is assigned to.

**Returns:** `TRUE`, when p_user_name currently has the role identified by p_role_static_id, but the roles identified by p_role_ids do not include the role identified by p_role_static_id. `FALSE` in all other cases.

### `remove_all_user_roles (procedure)`

```plsql
procedure remove_all_user_roles (
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2 );
```

This procedure removes all assigned roles from a user.

**Parameters**

- `p_application_id`: The application ID for which you want to remove all assigned roles from a user. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user to remove all assigned roles from.

### `remove_user_role (procedure)`

```plsql
procedure remove_user_role (
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2,
    p_role_id        in number );
```

**Parameters**

- `p_application_id`: The application ID from which you want to remove an assigned role from a user. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user to remove the role from.
- `p_role_id`: The ID of the role.

### `remove_user_role (procedure)`

```plsql
procedure remove_user_role (
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2,
    p_role_static_id in varchar2 );
```

**Parameters**

- `p_application_id`: The application ID from which you want to remove an assigned role from a user. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user to remove the role from.
- `p_role_static_id`: The case insensitive name of the role static ID.

### `replace_user_roles (procedure)`

```plsql
procedure replace_user_roles (
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2,
    p_role_ids       in wwv_flow_t_number );
```

**Parameters**

- `p_application_id`: The application ID for which you want to replace the user role. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user whose role to replace.
- `p_role_ids`: The array of NUMBER type role IDs.

### `replace_user_roles (procedure)`

```plsql
procedure replace_user_roles (
    p_application_id  in number   default wwv_flow_security.g_flow_id,
    p_user_name       in varchar2,
    p_role_static_ids in wwv_flow_t_varchar2 );
```

**Parameters**

- `p_application_id`: The application ID for which you want to replace the user roles. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user whose role to replace.
- `p_role_static_ids`: The array of case insensitive VARCHAR2 type role static IDs.
