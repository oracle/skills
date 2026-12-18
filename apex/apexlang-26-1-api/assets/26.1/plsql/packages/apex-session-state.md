# APEX_SESSION_STATE

Source: `core/wwv_flow_session_state_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_SESSION_STATE_API`.

The `APEX_SESSION_STATE` package encapsulates utilities needed to read and assign session state values.

Full package contracts: [APEX_SESSION_STATE](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_SESSION_STATE.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `get_boolean (function)`

```plsql
function get_boolean (
    p_item in varchar2 )
    return boolean;
```

This function returns the value of a page item identified by `p_item` as BOOLEAN.

**Parameters**

- `p_item`: The item name.

### `get_clob (function)`

```plsql
function get_clob (
    p_item in varchar2 )
    return clob;
```

This function returns the value of a CLOB item identified by `p_item`.

**Parameters**

- `p_item`: The item name.

### `get_number (function)`

```plsql
function get_number (
    p_item in varchar2 )
    return number;
```

This function returns the value of a page item identified by `p_item` as NUMBER. This function uses the item's format mask to perform the conversion.

**Parameters**

- `p_item`: The item name.

### `get_timestamp (function)`

```plsql
function get_timestamp (
    p_item in varchar2 )
    return timestamp;
```

This function returns the value of a page item identified by `p_item` as TIMESTAMP. This function uses the item's format mask to perform the conversion.

**Parameters**

- `p_item`: The item name.

### `get_value (function)`

```plsql
function get_value (
    p_item in varchar2 )
    return t_value;
```

This function returns the value of a page item identified by `p_item` as a generic `t_value`.

**Parameters**

- `p_item`: The item name.

### `get_varchar2 (function)`

```plsql
function get_varchar2 (
    p_item in varchar2 )
    return varchar2;
```

This function returns the value of a VARCHAR2 item identified by `p_item`. This function is the equivalent of the `V` function. This function raises an exception for values of data type CLOB.

**Parameters**

- `p_item`: The item name.

### `set_value (procedure)`

```plsql
procedure set_value (
    p_item   in varchar2,
    p_value  in varchar2,
    p_commit in boolean default true );
```

**Parameters**

- `p_item`: The item name.
- `p_value`: The item value.
- `p_commit`: If `TRUE` (the default), commit after modifying the session state. If `FALSE`, or if the existing value in session state equals `p_value`, no commit is issued. This parameter gets ignored when the application's Session…

### `set_value (procedure)`

```plsql
procedure set_value (
    p_item   in varchar2,
    p_value  in clob,
    p_commit in boolean default true );
```

**Parameters**

- `p_item`: The item name.
- `p_value`: The item value.
- `p_commit`: If `TRUE` (the default), commit after modifying the session state. If `FALSE`, or if the existing value in session state equals `p_value`, no commit is issued. This parameter gets ignored when the application's Session…

### `set_value (procedure)`

```plsql
procedure set_value (
    p_item   in varchar2,
    p_value  in boolean,
    p_commit in boolean default true );
```

**Parameters**

- `p_item`: The item name.
- `p_value`: The item value.
- `p_commit`: If `TRUE` (the default), commit after modifying the session state. If `FALSE`, or if the existing value in session state equals `p_value`, no commit is issued. This parameter gets ignored when the application's Session…

### `set_value (procedure)`

```plsql
procedure set_value (
    p_item   in varchar2,
    p_value  in t_value,
    p_commit in boolean default true );
```

**Parameters**

- `p_item`: The item name.
- `p_value`: The item value.
- `p_commit`: If `TRUE` (the default), commit after modifying the session state. If `FALSE`, or if the existing value in session state equals `p_value`, no commit is issued. This parameter gets ignored when the application's Session…
