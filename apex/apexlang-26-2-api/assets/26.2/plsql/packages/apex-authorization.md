# APEX_AUTHORIZATION

Source: `core/wwv_flow_authorization_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_AUTHORIZATION_API`.

The `APEX_AUTHORIZATION` package contains public utility functions used for controlling and querying access rights to the application.

Full package contracts: [APEX_AUTHORIZATION](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_AUTHORIZATION.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `enable_dynamic_groups (procedure)`

```plsql
procedure enable_dynamic_groups (
    p_group_names in wwv_flow_t_varchar2 );
```

This procedure enables groups in the current session. These groups do not have to be created in the Oracle APEX workspace repository, but can be loaded from an LDAP repository or retrieved from a trusted HTTP header. Enabling a group that exists in the… Note: See also View APEX_WORKSPACE_SESSION_GROUPS and View…

**Parameters**

- `p_group_names`: Table of group names.

### `has_access (function)`

```plsql
function has_access (
    p_static_id in varchar2 )
    return boolean;
```

Determines if the current user passes the authorization Static ID For performance reasons, authorization results are cached. Because of this, the function may not always evaluate the authorization when called, but take the result out of the cache.

**Parameters**

- `p_static_id`: The Static ID of an authorization scheme in the application.

**Returns:** `TRUE`, if the authorization is successful, `FALSE` otherwise.

### `is_authorized (function)`

```plsql
function is_authorized (
    p_authorization_name in varchar2 )
    return boolean;
```

Determine if the current user passes the authorization with name `P_AUTHORIZATION_NAME`. For performance reasons, authorization results are cached. Because of this, the function may not always evaluate the authorization when called, but take the result out…

**Parameters**

- `p_authorization_name`: The name of an authorization scheme in the application.

**Returns:** `TRUE`, if the authorization is successful, `FALSE` otherwise.

### `reset_cache (procedure)`

```plsql
procedure reset_cache;
```

Copyright (c) 1999, 2024, Oracle and/or its affiliates. The `APEX_AUTHORIZATION` package contains public utility functions used for controlling and querying access rights to the application. This procedure resets the authorization caches for the session and…
