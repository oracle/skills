# APEX_APP_SETTING

Source: `core/wwv_flow_app_setting_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_APP_SETTING_API`.

The `APEX_APP_SETTING` package provides utilities you can use when programming in the Oracle APEX environment related to application setting shared components. You can use the `APEX_APP_SETTING` package to get and set…

Full package contracts: [APEX_APP_SETTING](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_APP_SETTING.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `get_value (function)`

```plsql
function get_value (
    p_name        in varchar2,
    p_raise_error in boolean default false )
    return varchar2;
```

This function gets the application setting value in the current application.

**Parameters**

- `p_name`: The case-insensitive name of the application setting. The function raises an error if: - the application setting name does not exist. - the build option associated with the application setting is disabled.
- `p_raise_error`: If set to `TRUE`, the procedure raises an error if an application setting with the passed name does not exist.

### `set_value (procedure)`

```plsql
procedure set_value (
    p_name        in varchar2,
    p_value       in varchar2 default null,
    p_raise_error in boolean  default false );
```

Copyright (c) 1999, 2024, Oracle and/or its affiliates. The `APEX_APP_SETTING` package provides utilities you can use when programming in the Oracle APEX environment related to application setting shared components. You can use the `APEX_APP_SETTING` package…

**Parameters**

- `p_name`: The case-insensitive name of the application setting. The function raises an error if: - the application setting name does not exist. - the build option associated with the application setting is disabled.
- `p_value`: The value of the application setting. The function raises an error if: - The value is set to required, but null value passed. - The valid values are defined, but the value is not in one of the valid values.
- `p_raise_error`: If set to`TRUE` and an error occurs, then this procedure raises an error message. If set to `FALSE`, all error messages are suppressed. This API updates application setting values only when no error occurs.
