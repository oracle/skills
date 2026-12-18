# APEX_T_JAVASCRIPT_OBJECT

Source: `core/wwv_flow_t_javascript_object.sql` at `origin/release-26.1` (c7510cf46e); public SQL object type `WWV_FLOW_T_JAVASCRIPT_OBJECT`.

The `APEX_T_JAVASCRIPT_OBJECT` object type is a utility for constructing JavaScript objects to be passed onto the browser.

Published API catalog: [Oracle APEX 26.1 API Reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `append (member procedure)`

```plsql
member procedure append (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_value     in varchar2,
    p_omit_null in boolean default true );
```

Append a value of type VARCHAR2 to an array.

**Parameters**

- `p_value`: The value.
- `p_omit_null`: Whether to omit the value if it is null.

### `append (member procedure)`

```plsql
member procedure append (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_value     in number,
    p_omit_null in boolean default true );
```

Append a value of type NUMBER to an array.

**Parameters**

- `p_value`: The value.
- `p_omit_null`: Whether to omit the value if it is null.

### `append (member procedure)`

```plsql
member procedure append (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_value     in boolean,
    p_omit_null in boolean default true );
```

Append a value of type BOOLEAN to an array.

**Parameters**

- `p_value`: The value.
- `p_omit_null`: Whether to omit the value if it is null.

### `append (member procedure)`

```plsql
member procedure append (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_value     in clob,
    p_omit_null in boolean default true );
```

Append a value of type CLOB to an array.

**Parameters**

- `p_value`: The value.
- `p_omit_null`: Whether to omit the value if it is null.

### `append (member procedure)`

```plsql
member procedure append (
    self    in out nocopy wwv_flow_t_javascript_object,
    p_value in wwv_flow_t_javascript_object );
```

Append an object to an array. The object being appended must already be properly formed.

**Parameters**

- `p_value`: The object.

### `append (member procedure)`

```plsql
member procedure append (
    self            in out nocopy wwv_flow_t_javascript_object,
    p_value         in wwv_flow_t_varchar2,
    p_spread        in boolean default false,
    p_omit_empty    in boolean default true );
```

Appends an array of VARCHAR2 to an array.

**Parameters**

- `p_value`: The array.
- `p_spread`: Whether to append the values to the currently opened array as opposed to creating a new one.
- `p_omit_empty`: Whether to omit the array if it is empty.

### `append (member procedure)`

```plsql
member procedure append (
    self            in out nocopy wwv_flow_t_javascript_object,
    p_value         in wwv_flow_t_number,
    p_spread        in boolean default false,
    p_omit_empty    in boolean default true );
```

Appends an array of NUMBER to an array.

**Parameters**

- `p_value`: The array.
- `p_spread`: Whether to append the values to the currently opened array as opposed to creating a new one.
- `p_omit_empty`: Whether to omit the array if it is empty.

### `append_function (member procedure)`

```plsql
member procedure append_function (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_code      in varchar2,
    p_type      in pls_integer,
    p_omit_null in boolean default true );
```

Appends a function to an array. The function will be added unescaped. Ensure the contents of the function are trusted. Do not add untrusted data such as data coming from an end-user. The function being added can either be a complete function, in which case…

**Parameters**

- `p_code`: The value.
- `p_type`: The type of code being added, use one of the constants: apex_javascript.c_type_function apex_javascript.c_type_function_body apex_javascript.c_type_expression
- `p_omit_null`: Whether to omit the value if it is null.

### `append_raw (member procedure)`

```plsql
member procedure append_raw (
    self    in out nocopy wwv_flow_t_javascript_object,
    p_value in varchar2 );
```

Appends an unescaped value to an array. Note: The value is added without escaping, so ensure the content of the value is trusted. Do not use this method to add untrusted data, such as input from an end-user.

**Parameters**

- `p_value`: The value.

### `close_array (member procedure)`

```plsql
member procedure close_array (
    self in out nocopy wwv_flow_t_javascript_object );
```

Closes an array. An opened array must always be closed by calling `close_array`.

### `close_object (member procedure)`

```plsql
member procedure close_object (
    self in out nocopy wwv_flow_t_javascript_object );
```

Closes an object. An opened object must always be closed by calling `close_object`.

### `is_null (member function)`

```plsql
member function is_null (
    self  in out nocopy wwv_flow_t_javascript_object );
```

Checks if the object type is null.

**Returns:** True the object type has not been written to since initialization. ~~~ declare l_obj apex_t_javascript_object := apex_t_javascript_object(); begin sys.dbms_output.put_line( case when l_obj.is_null then 'true' else 'false' end );…

### `open_array (member procedure)`

```plsql
member procedure open_array (
    self    in out nocopy wwv_flow_t_javascript_object,
    p_key   in varchar2 default null );
```

Opens an array. Call this procedure without providing `p_key` to open the root array or when within another array, or provide `p_key` to open an array when within an object. Note: when creating a new `APEX_T_JAVASCRIPT_OBJECT`, always begin by calling `open_object` or `open_array` without specifying `p_key`. This…

**Parameters**

- `p_key`: An optional key.

### `open_object (member procedure)`

```plsql
member procedure open_object (
    self    in out nocopy wwv_flow_t_javascript_object,
    p_key   in varchar2 default null );
```

Opens an object. Call this procedure without providing `p_key` to open the root object or when within an array, or provide `p_key` to open an object when within another object. Note: when creating a new `APEX_T_JAVASCRIPT_OBJECT`, always begin by calling `open_object` or `open_array` without specifying `p_key`. This…

**Parameters**

- `p_key`: An optional key.

### `put (member procedure)`

```plsql
member procedure put (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_key       in varchar2,
    p_value     in varchar2,
    p_omit_null in boolean default true );
```

Adds a key value pair of type VARCHAR2 to an object.

**Parameters**

- `p_key`: The key.
- `p_value`: The value.
- `p_omit_null`: Whether to omit the key value pair if the value is null.

### `put (member procedure)`

```plsql
member procedure put (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_key       in varchar2,
    p_value     in number,
    p_omit_null in boolean default true );
```

Adds a key value pair of type NUMBER to an object.

**Parameters**

- `p_key`: The key.
- `p_value`: The value.
- `p_omit_null`: Whether to omit the key value pair if the value is null.

### `put (member procedure)`

```plsql
member procedure put (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_key       in varchar2,
    p_value     in boolean,
    p_omit_null in boolean default true );
```

Adds a key value pair of type BOOLEAN to an object.

**Parameters**

- `p_key`: The key.
- `p_value`: The value.
- `p_omit_null`: Whether to omit the key value pair if the value is null.

### `put (member procedure)`

```plsql
member procedure put (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_key       in varchar2,
    p_value     in clob,
    p_omit_null in boolean default true );
```

Adds a key value pair of type CLOB to an object.

**Parameters**

- `p_key`: The key.
- `p_value`: The value.
- `p_omit_null`: Whether to omit the key value pair if the value is null.

### `put (member procedure)`

```plsql
member procedure put (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_key       in varchar2,
    p_value     in wwv_flow_t_javascript_object );
```

Adds another object as a key value pair to the object. The object being added must already be properly formed.

**Parameters**

- `p_key`: The key.
- `p_value`: The value.

### `put (member procedure)`

```plsql
member procedure put (
    self            in out nocopy wwv_flow_t_javascript_object,
    p_key           in varchar2,
    p_value         in wwv_flow_t_varchar2,
    p_omit_empty    in boolean default true );
```

Adds an array of VARCHAR2 to an object.

**Parameters**

- `p_key`: The key.
- `p_value`: The array.
- `p_omit_empty`: Whether to omit the array if it is empty.

### `put (member procedure)`

```plsql
member procedure put (
    self            in out nocopy wwv_flow_t_javascript_object,
    p_key           in varchar2,
    p_value         in wwv_flow_t_number,
    p_omit_empty    in boolean default true );
```

Adds an array of NUMBER to an object.

**Parameters**

- `p_key`: The key.
- `p_value`: The array.
- `p_omit_empty`: Whether to omit the array if it is empty.

### `put_function (member procedure)`

```plsql
member procedure put_function (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_key       in varchar2,
    p_code      in varchar2,
    p_type      in pls_integer,
    p_omit_null in boolean default true );
```

Adds a function to an object. Note: The function is added without escaping, so ensure the content of the function is trusted. Do not use this method to add untrusted data, such as input from an end-user. The…

**Parameters**

- `p_key`: The key.
- `p_code`: The JavaScript code.
- `p_type`: The type of code being added, use one of the constants: apex_javascript.c_type_function apex_javascript.c_type_function_body apex_javascript.c_type_expression
- `p_omit_null`: Whether to omit the key value pair if the value is null.

### `put_raw (member procedure)`

```plsql
member procedure put_raw (
    self        in out nocopy wwv_flow_t_javascript_object,
    p_key       in varchar2,
    p_value     in varchar2 );
```

Adds an unescaped value to an object. Note: The value is added without escaping, so ensure the content of the value is trusted. Do not use this method to add untrusted data, such as input from an end-user.

**Parameters**

- `p_key`: The key.
- `p_value`: The value.

### `reset (member procedure)`

```plsql
member procedure reset (
    self in out nocopy wwv_flow_t_javascript_object );
```

Resets the object type.

### `to_clob (member function)`

```plsql
member function to_clob (
    self  in out nocopy wwv_flow_t_javascript_object );
```

Stringifies the object.

**Returns:** The object as a CLOB. Throws an error if the object is not well formed or has unclosed structures. If no methods have been called on the object, `null` as a string is returned.

**Example**

```plsql
declare
l_obj apex_t_javascript_object := apex_t_javascript_object();
begin
l_obj.open_object;
l_obj.close_object;
sys.dbms_output.put_line( l_obj.to_clob );
end;
Output:
{}
```

### `wwv_flow_t_javascript_object (constructor function)`

```plsql
constructor function wwv_flow_t_javascript_object (
    self        in out nocopy wwv_flow_t_javascript_object );
```

Instantiates a new `APEX_T_JAVASCRIPT_OBJECT`. This constructor does not take any parameters.
