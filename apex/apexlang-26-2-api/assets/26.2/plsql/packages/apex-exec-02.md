# APEX_EXEC routines, part 2

[API index](./apex-exec.md) · Source `core/wwv_flow_exec_api.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_EXEC](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_EXEC.html).

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            varchar2 );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            number );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            binary_double );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            date );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            timestamp );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            timestamp with time zone );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            timestamp with local time zone );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            yminterval_unconstrained );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            dsinterval_unconstrained );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            blob );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            bfile );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            clob );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            mdsys.sdo_geometry );
```

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            sys.anydata );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            boolean );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_data_type  in            t_data_type,
    p_value      in            t_value );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_data_type`
- `p_value`: Parameter value.

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters          in out nocopy t_parameters,
    p_name                in            varchar2,
    p_value               in            varchar2,
    p_data_type           in            t_data_type,
    p_format_mask         in            varchar2 default null );
```

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_value`: Parameter value.
- `p_data_type`
- `p_format_mask`

### `add_parameter (procedure)`

```plsql
procedure add_parameter (
    p_parameters in out nocopy t_parameters,
    p_name       in            t_column_name,
    p_value      in            vector );
```

### `add_vector_distance_column (procedure)`

```plsql
procedure add_vector_distance_column (
    p_columns in out nocopy t_columns );
```

Adds the `APEX$VECTOR_DISTANCE` column to the column collection. This is mandatory for the Vector Search specific add_filter procedure.

**Parameters**

- `p_columns`: columns array

### `clear_dml_rows (procedure)`

```plsql
procedure clear_dml_rows(
    p_context               in t_context );
```

This procedure clears all DML rows which have been added with `ADD_DML_ROWS` so far.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

### `close (procedure)`

```plsql
procedure close(
    p_context in t_context );
```

This procedure closes the query context and releases resources. Note: Make sure to always call this procedure after work has finished or an exception occurred.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

### `close_array (procedure)`

```plsql
procedure close_array(
    p_context               in t_context );
```

This procedure closes the current array and returns the "cursor" back to the parent element. Subsequent calls to `SET_VALUE` will target attributes of the parent element (or root row, if there is no parent element). Can only be called after calling…

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

### `column_exists (function)`

```plsql
function column_exists(
    p_columns            in t_columns,
    p_column_name        in varchar2,
    p_parent_column_path in varchar2 default null )
    return boolean;
```

This functions checks whether a column already exists in the columns array.

**Parameters**

- `p_columns`: The columns array.
- `p_column_name`: The column name.
- `p_parent_column_path`: The path to the parent column to look the index up within.

**Returns:** `TRUE` if the column exists, `FALSE` otherwise.

### `convert_to_value (function)`

```plsql
function convert_to_value (
    p_data_type   in t_data_type,
    p_format_mask in varchar2,
    p_value       in varchar2,
    p_is_filter   in boolean default false )
    return wwv_flow_exec_api.t_value;
```

convert a VARCHAR2 value to an instance of the T_VALUE type of the provided data type, and with applying the provided format mask.

**Parameters**

- `p_data_type`: desired data type of the t_value instance
- `p_format_mask`: format mask to use in the TO_{type} expressions
- `p_value`: VARCHAR2 value to convert
- `p_is_filter`: Internal:

**Returns:** the value, converted to T_VALUE using the requested data type

### `convert_to_varchar2 (function)`

```plsql
function convert_to_varchar2(
    p_value              in t_value,
    p_data_type          in t_data_type,
    p_format_mask        in varchar2 )
    return varchar2;
```

TO_CHAR implementation for a T_VALUE instance.

**Parameters**

- `p_value`: T_VALUE value to convert
- `p_data_type`: data type of the t_value instance
- `p_format_mask`: format mask to use

**Returns:** the VARCHAR2 value

### `copy_data (procedure)`

```plsql
procedure copy_data(
    p_from_context          in out nocopy t_context,
    p_to_context            in out nocopy t_context,
    p_operation_column_name in            varchar2 default null);
```

This procedure fetches all rows from the source context and writes to the target context. Useful for copying data between different data sources (such as local to remote, or remote to REST Data Source). Array columns are not supported by the `COPY_DATA`…

**Parameters**

- `p_from_context`: Query context to fetch rows from.
- `p_to_context`: DML context to write rows to.
- `p_operation_column_name`: Column in the query context to indicate the DML operation to execute on the target context. Possible values are: `"I"`: insert the row on the target (DML) context `"U"`: update the row on the target (DML) context…

### `describe_query (function)`

```plsql
function describe_query(
    p_columns                in t_columns          default c_empty_columns )
    return t_columns;
```

**Parameters**

- `p_columns`: Columns to be selected from the data source. Can be used to restrict the set of columns being returned.

**Returns:** A `t_columns object`, describing the columns and data types.

### `describe_query (function)`

```plsql
function describe_query(
    p_location                   in t_location,
    p_table_owner                in varchar2           default null,
    p_table_name                 in varchar2           default null,
    p_match_clause               in varchar2           default null,
    p_columns_clause             in varchar2           default null,
    p_test_for_rowid             in boolean            default false,
    p_sql_query                  in varchar2           default null,
    p_function_body              in varchar2           default null,
    p_function_body_language     in t_language         default c_lang_plsql,
    p_optimizer_hint             in varchar2           default null,
    p_server_static_id           in varchar2           default null,
    p_module_static_id           in varchar2           default null,
    p_post_process_type          in t_post_processing  default null,
    p_columns                    in t_columns          default c_empty_columns,
    p_array_column_name          in varchar2           default null,
    p_duality_view_static_id     in varchar2           default null,
    p_json_source_static_id      in varchar2           default null )
    return t_columns;
```

**Parameters**

- `p_location`: Location to open the query context for. Use the `c_location_*` constants.
- `p_table_owner`: Table owner when query type TABLE is used.
- `p_table_name`: Table name when query type TABLE is used.
- `p_match_clause`: Match clause to append when query type GRAPH is used.
- `p_columns_clause`: Columns clause to append when query type GRAPH is used.
- `p_test_for_rowid`: Whether to attempt including the ROWID column to the query being described.
- `p_sql_query`: SQL Query to execute when query type SQL Query is used.
- `p_function_body`: Function body returning SQL query.
- `p_function_body_language`: Programming Language used for p_function_body. Use the c_lang_* constants.
- `p_optimizer_hint`: Optimizer hint to be applied to the most outer SQL query generated by APEX.
- `p_server_static_id`: Static ID of the Remote Server when REST Enabled SQL is used.
- `p_module_static_id`: Static ID of the REST Data Source.
- `p_post_process_type`: Type of post processing to be applied to the REST Data Source result data.
- `p_columns`: Columns to be selected from the data source. Can be used to restrict the set of columns being returned.
- `p_array_column_name`: Name of an array column within the REST Source data profile.
- `p_duality_view_static_id`: Static ID of the Duality View Source.
- `p_json_source_static_id`: Static ID of the JSON Source.

**Returns:** A `t_columns` object, describing the columns and data types.

### `enquote_literal (function)`

```plsql
function enquote_literal(
    p_str               in varchar2,
    p_for_database      in t_database_type default null )
    return varchar2;
```

This function enquotes a string literal and escape contained quotes. This function works for all database types supported by APEX over REST Enabled SQL.

**Parameters**

- `p_str`: String literal to enquote.
- `p_for_database`: Target database to enquote for. If omitted, the function will enquote for the target database of the currently executed region.

**Returns:** The enquoted string literal.

### `enquote_name (function)`

```plsql
function enquote_name(
    p_str               in varchar2,
    p_for_database      in t_database_type default null )
    return varchar2;
```

This function enquotes a database object name and (if applicable) escape contained quotes. This function works for all database types supported by APEX over REST Enabled SQL.

**Parameters**

- `p_str`: Object name to enquote.
- `p_for_database`: Target database to enquote for. If omitted, the function will enquote for the target database of the currently executed region.

**Returns:** The enquoted object name.

### `execute_dml (procedure)`

```plsql
procedure execute_dml(
    p_context               in t_context,
    p_continue_on_error     in boolean default false );
```

This procedure executes the DML context. To be called after: the context has been opened (`OPEN_DML_CONTEXT`) one or many DML rows have been added with `ADD_DML_ROW` column values have been set with `SET_VALUES`, `SET_NULL` or `SET_VALUE`

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_continue_on_error`: Whether to continue executing DML for the remaining rows after an error occurred. Defaults to `FALSE`.

### `execute_plsql (procedure)`

```plsql
procedure execute_plsql (
    p_plsql_code in varchar2 );
```

**Parameters**

- `p_plsql_code`: PL/SQL code to execute. Based on the settings of the current process or process-type plug-in, the code is executed locally or remote.

### `execute_plsql (procedure)`

```plsql
procedure execute_plsql (
    p_plsql_code      in     varchar2,
    p_auto_bind_items in     boolean      default true,
    p_sql_parameters  in out t_parameters );
```

**Parameters**

- `p_plsql_code`: PL/SQL code to be executed. Based on the settings of the current process or process-type plug-in, the code is executed locally or remote.
- `p_auto_bind_items`: Whether to automatically bind page item values for IN *and* OUT direction. If the PL/SQL code references bind variables which are not page items, this must be set to `FALSE`. Default: `TRUE`.
- `p_sql_parameters`: Additional bind variables, if needed. Note that `EXECUTE_PLSQL` binds all `p_sql_parameters` as `VARCHAR2`; so if the `t_parameter` has been created as NUMBER, DATE or other data types, it will be implicitly converted…

### `execute_remote_plsql (procedure)`

```plsql
procedure execute_remote_plsql(
    p_server_static_id in varchar2,
    p_plsql_code       in varchar2 );
```

**Parameters**

- `p_server_static_id`: Static ID of the ORDS REST Enabled SQL Instance.
- `p_plsql_code`: PL/SQL code to be executed.

### `execute_remote_plsql (procedure)`

```plsql
procedure execute_remote_plsql(
    p_server_static_id  in     varchar2,
    p_plsql_code        in     varchar2,
    p_auto_bind_items   in     boolean      default true,
    p_sql_parameters    in out t_parameters );
```

**Parameters**

- `p_server_static_id`: Static ID of the ORDS REST Enabled SQL Instance.
- `p_plsql_code`: PL/SQL code to be executed.
- `p_auto_bind_items`: Whether to automatically bind page item values for IN *and* OUT direction. If the PL/SQL code references bind variables which are not page items, this must be set to `FALSE`. Defaults `TRUE`.
- `p_sql_parameters`: Additional bind variables; if needed.

### `execute_rest_source (procedure)`

```plsql
procedure execute_rest_source (
    p_static_id        in            varchar2,
    p_operation        in            varchar2,
    p_url_pattern      in            varchar2         default null,
    p_parameters       in out nocopy t_parameters );
```

**Parameters**

- `p_static_id`: Static ID of the REST Data Source.
- `p_operation`: HTTP operation (for example, POST, GET, DELETE).
- `p_url_pattern`: If multiple operations with the same name exist, specify the URL pattern, as defined in Shared Components, to identify the REST source operation.
- `p_parameters`: Parameter values to pass to the external REST Data Source. Note that HTTP Headers, URL Patterns and other parameters being passed to a REST Data Source are typically strings. Oracle recommends that you explicitly pass…

**Returns:** An array with `OUT` parameter values, received from the REST Data Source.

### `execute_rest_source (procedure)`

```plsql
procedure execute_rest_source (
    p_static_id           in            varchar2,
    p_operation_static_id in            varchar2,
    p_parameters          in out nocopy t_parameters );
```

**Parameters**

- `p_static_id`: Static ID of the REST Data Source.
- `p_operation_static_id`: Static ID of the operation within the REST Data Source.
- `p_parameters`: Parameter values to pass to the external REST Data Source. Note that HTTP Headers, URL Patterns and other parameters being passed to a REST Data Source are typically strings. Oracle recommends that you explicitly pass…

**Returns:** An array with `OUT` parameter values, received from the REST Data Source.

### `execute_web_source (procedure), deprecated`

```plsql
procedure execute_web_source (
    p_module_static_id in            varchar2,
    p_operation        in            varchar2,
    p_url_pattern      in            varchar2         default null,
    p_parameters       in out nocopy t_parameters );
```

Use `EXECUTE_REST_SOURCE` instead. This procedure executes a web source operation based on module static id, operation name and URL pattern (if required). Use the `t_parameters` array to pass in…

**Parameters**

- `p_module_static_id`: Static ID of the web source module.
- `p_operation`: Name of the operation (for example, POST, GET, DELETE).
- `p_url_pattern`: If multiple operations with the same name exist, specify the URL pattern, as defined in Shared Components, to identify the web source operation.
- `p_parameters`: Parameter values to pass to the external web Source.

**Returns:** `p_parameters`: Array with `OUT` parameter values, received from the Web Source Module.

### `get_anydata (function)`

```plsql
function get_anydata (
    p_context    in t_context,
    p_column_idx in pls_integer ) return sys.anydata;
```

### `get_anydata (function)`

```plsql
function get_anydata (
    p_context    in t_context,
    p_column_name in varchar2 ) return sys.anydata;
```

### `get_array_row_dml_operation (function)`

```plsql
function get_array_row_dml_operation(
    p_context               in t_context) return t_dml_operation;
```

This function returns the DML operation type for the current array element. Can only be called when being inside an array column; otherwise an error message is being called. To be used within a REST Data Source Plug-In when plug-in actions are to be executed…

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** The DML type, as instance of `t_dml_operation`, for the current array row.

### `get_array_row_version_checksum (function)`

```plsql
function get_array_row_version_checksum(
    p_context               in t_context)
    return varchar2;
```

This function returns the row version checksum for the current nested array row. Can only be called inside an array column; otherwise an error message is called. To be used within a REST Data Source Plug-In when a checksum for an array element is needed to…

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** Row version checksum for the nested current array row.

### `get_binary_number (function)`

```plsql
function get_binary_number (
    p_context     in t_context,
    p_column_idx  in pls_integer ) return binary_double;
```

### `get_binary_number (function)`

```plsql
function get_binary_number (
    p_context     in t_context,
    p_column_name in varchar2 ) return binary_double;
```

### `get_blob (function)`

```plsql
function get_blob (
    p_context    in t_context,
    p_column_idx in pls_integer ) return blob;
```

### `get_blob (function)`

```plsql
function get_blob (
    p_context    in t_context,
    p_column_name in varchar2 ) return blob;
```

### `get_boolean (function)`

```plsql
function get_boolean (
    p_context    in t_context,
    p_column_idx in pls_integer ) return boolean;
```

### `get_boolean (function)`

```plsql
function get_boolean (
    p_context     in t_context,
    p_column_name in varchar2 ) return boolean;
```

### `get_clob (function)`

```plsql
function get_clob (
    p_context    in t_context,
    p_column_idx in pls_integer ) return clob;
```

### `get_clob (function)`

```plsql
function get_clob (
    p_context    in t_context,
    p_column_name in varchar2 ) return clob;
```

### `get_column (function)`

```plsql
function get_column(
    p_context    in t_context,
    p_column_idx in pls_integer ) return t_column;
```

This function returns detailed information about a result set column.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_idx`: Index (position) of the column to retrieve information for.

**Returns:** A `t_columns` object with column meta data.

### `get_columns (function)`

```plsql
function get_columns(
    p_context    in t_context )
    return t_columns;
```

This function returns the list of columns containing detailed information about each column.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** A `t_columns` object with column meta data.

### `get_column_count (function)`

```plsql
function get_column_count (
    p_context in t_context ) return pls_integer;
```

This function returns the result column count for the current execution context.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
