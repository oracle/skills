# APEX_EXEC routines, part 5

[API index](./apex-exec.md) · Source `core/wwv_flow_exec_api.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_EXEC](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_EXEC.html).

### `purge_web_source_cache (procedure), deprecated`

```plsql
procedure purge_web_source_cache(
    p_module_static_id     in varchar2,
    p_current_session_only in boolean default false );
```

Use `PURGE_REST_SOURCE_CACHE` instead. This procedure purges the local cache for a Web Source module. The Web source module must exist in the current application and is being identified by its…

**Parameters**

- `p_module_static_id`: Static ID of the web source module to invoke.
- `p_current_session_only`: Specify `TRUE` to only purge entries that where saved for the current session. Default `FALSE`.

### `resume_deep_sec (procedure)`

```plsql
procedure resume_deep_sec;
```

resumes suspended Deep Data Security for the next SQL or PL/SQL execution.

### `set_array_current_row (procedure)`

```plsql
procedure set_array_current_row(
    p_context               in t_context,
    p_current_row_idx       in pls_integer );
```

This procedure moves the "cursor" to the given row within the current array. Currently only supported for contexts on REST Data Sources.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_current_row_idx`: Row within the child array to place the cursor on.

### `set_array_row_version_checksum (procedure)`

```plsql
procedure set_array_row_version_checksum(
    p_context               in t_context,
    p_checksum              in varchar2 );
```

This procedure sets the row version checksum for the current nested array row. Can only be called when being inside an array column; otherwise an error message is called. The checksum is to be used by a REST Data Source Plug-In, when performing plug-in…

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_checksum`: Checksum to use for lost-update detection of this array row.

### `set_current_row (procedure)`

```plsql
procedure set_current_row(
    p_context               in t_context,
    p_row_idx               in pls_integer );
```

Sets the current row pointer of a DML context to the given row number. Subsequent `SET_VALUE` invocations will affect the row with this row number. Note: This function only works with DML contexts, an error message is raised when called on a query context.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_row_idx`: Row number to set the "current row" pointer to.

### `set_null (procedure)`

```plsql
procedure set_null(
    p_context               in t_context,
    p_column_position       in pls_integer );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.

### `set_null (procedure)`

```plsql
procedure set_null(
    p_context               in t_context,
    p_column_name           in varchar2 );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value.

### `set_row_status (procedure)`

```plsql
procedure set_row_status(
    p_context               in t_context,
    p_sqlcode               in pls_integer,
    p_sqlerrm               in varchar2 );
```

Sets error status for the current row. This is useful for REST Data Source Plug-In DML functions where we need to report on the error or success status for a given row after performing the actual REQUEST.

**Parameters**

- `p_context`: context object obtained with one of the OPEN_ functions
- `p_sqlcode`: Error code to report for this row
- `p_sqlerrm`: Error message to report for this row

### `set_row_version_checksum (procedure)`

```plsql
procedure set_row_version_checksum(
    p_context               in t_context,
    p_checksum              in varchar2 );
```

This procedure sets the row version checksum to use for lost update detection for the current DML row. To be called after `ADD_DML_ROW`.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_checksum`: Checksum to use for lost-update detection of this row.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in varchar2 );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in varchar2 );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in number );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in number );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in binary_double );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in binary_double );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in date );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in date );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in timestamp );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in timestamp );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in timestamp with time zone);
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in timestamp with time zone);
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in timestamp with local time zone);
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in timestamp with local time zone);
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in dsinterval_unconstrained );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in dsinterval_unconstrained );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in yminterval_unconstrained );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in yminterval_unconstrained );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in clob );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set. apex_exec.set_value( p_context => l_dml_context, p_column_position => 6, p_value => to_clob ('This is a large text value stored in a CLOB column.') );

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in clob );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in blob );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in blob );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in sys.anydata );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in sys.anydata );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in mdsys.sdo_geometry );
```

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in mdsys.sdo_geometry );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_value                 in boolean);
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_value`: Value to set.

### `set_value (procedure)`

```plsql
procedure set_value(
    p_context               in t_context,
    p_column_name           in varchar2,
    p_value                 in boolean );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the column to set the value for.
- `p_value`: Value to set.

### `set_values (procedure)`

```plsql
procedure set_values(
    p_context               in t_context,
    p_source_context        in t_context );
```

This procedure sets all column values in the DML context with corresponding column values from the source (query) context. Useful for querying a row, changing only single columns and writing the row back.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_source_context`: Query context object to get column values from.

### `suspend_deep_sec (procedure)`

```plsql
procedure suspend_deep_sec;
```

suspends Deep Data Security usage for the next SQL or PL/SQL execution. This is to be used when an operation is not supported by Deep Data Security, for instance, starting a scheduler job using `dbms_scheduler.create_job`. To suspend Deep Data Security for a…

### `value_is_null (function)`

```plsql
function value_is_null(
    p_value     in t_value,
    p_data_type in t_data_type )
    return boolean;
```

tests whether a t_value instance is NULL.

**Parameters**

- `p_value`: a t_value instance
- `p_data_type`: data type of the t_value instance

**Returns:** true, if the t_value instance IS NULL, false otherwise
