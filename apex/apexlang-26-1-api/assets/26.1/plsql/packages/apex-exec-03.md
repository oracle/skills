# APEX_EXEC routines, part 3

[API index](./apex-exec.md) · Source `core/wwv_flow_exec_api.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_EXEC](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_EXEC.html).

### `get_column_position (function)`

```plsql
function get_column_position (
    p_context            in t_context,
    p_column_name        in varchar2,
    p_attribute_label    in varchar2  default null,
    p_is_required        in boolean   default false,
    p_data_type          in varchar2  default c_data_type_varchar2,
    p_parent_column_path in varchar2  default null )
    return pls_integer;
```

This function returns the array index for a given column alias. In order to do this lookup operation only once, Oracle recommends you to use `GET_COLUMN_POSITION` function before entering the `NEXT_ROW` loop. This saves on computing resources. An exception…

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_attribute_label`: Attribute label to format error messages.
- `p_column_name`: Column name.
- `p_is_required`: Indicates whether this is a required column.
- `p_data_type`: Indicates the requested data type.
- `p_parent_column_path`: Path to the parent column to look the index up within.

**Returns:** The position of the column in the query result set.

### `get_data_type (function)`

```plsql
function get_data_type(
    p_datatype_num in wwv_flow_exec_api.t_data_type ) return varchar2;
```

**Parameters**

- `p_datatype_num`: Data type constant of type `apex_exec.t_data_type`.

**Returns:** A `VARCHAR2` representation of the data type, as used by SQL.

### `get_data_type (function)`

```plsql
function get_data_type(
    p_datatype in varchar2 ) return wwv_flow_exec_api.t_data_type;
```

**Parameters**

- `p_datatype`: VARCHAR2 representation of the data type, as used by SQL.

**Returns:** Data type constant of type `apex_exec.t_data_type`.

### `get_date (function)`

```plsql
function get_date (
    p_context     in t_context,
    p_column_idx  in pls_integer ) return date;
```

### `get_date (function)`

```plsql
function get_date (
    p_context     in t_context,
    p_column_name in varchar2 ) return date;
```

### `get_dml_status_code (function)`

```plsql
function get_dml_status_code(
    p_context               in t_context) return number;
```

This function returns the SQL status code of the last context execution, for the current row.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** The DML status code of the current row. For local or remote SQL contexts, the ORA error code will be returned in case of an error, `NULL` in case of success. For REST Data Source contexts, the function returns the HTTP status code.

### `get_dml_status_message (function)`

```plsql
function get_dml_status_message(
    p_context               in t_context) return varchar2;
```

This function returns the SQL status message of the last context execution, for the current row.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** The DML status message of the current row. For local or remote SQL contexts, the ORA error message will be returned in case of an error, `NULL` in case of success. For REST Data Source contexts, the function will return the HTTP "reason…

### `get_intervald2s (function)`

```plsql
function get_intervald2s (
    p_context    in t_context,
    p_column_idx in pls_integer ) return dsinterval_unconstrained;
```

### `get_intervald2s (function)`

```plsql
function get_intervald2s (
    p_context    in t_context,
    p_column_name in varchar2 ) return dsinterval_unconstrained;
```

### `get_intervaly2m (function)`

```plsql
function get_intervaly2m (
    p_context    in t_context,
    p_column_idx in pls_integer ) return yminterval_unconstrained;
```

### `get_intervaly2m (function)`

```plsql
function get_intervaly2m (
    p_context    in t_context,
    p_column_name in varchar2 ) return yminterval_unconstrained;
```

### `get_number (function)`

```plsql
function get_number (
    p_context     in t_context,
    p_column_idx  in pls_integer ) return number;
```

### `get_number (function)`

```plsql
function get_number (
    p_context     in t_context,
    p_column_name in varchar2 ) return number;
```

### `get_parameter_binary_number (function)`

```plsql
function get_parameter_binary_number(
    p_parameters      in t_parameters,
    p_name            in varchar2 ) return binary_double;
```

This function returns a SQL parameter value. Typically used to retrieve values for `OUT` binds of an executed SQL or PL/SQL statement.

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.

**Returns:** The parameter value.

### `get_parameter_clob (function)`

```plsql
function get_parameter_clob(
    p_parameters      in t_parameters,
    p_name            in varchar2 ) return clob;
```

This function returns a SQL parameter value. Typically used to retrieve values for `OUT` binds of an executed SQL or PL/SQL statement.

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.

**Returns:** The parameter value.

### `get_parameter_date (function)`

```plsql
function get_parameter_date(
    p_parameters      in t_parameters,
    p_name            in varchar2 ) return date;
```

This function returns a SQL parameter value. Typically used to retrieve values for `OUT` binds of an executed SQL or PL/SQL statement.

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.

**Returns:** The parameter value.

### `get_parameter_interval_d2s (function)`

```plsql
function get_parameter_interval_d2s(
    p_parameters      in t_parameters,
    p_name            in varchar2 ) return dsinterval_unconstrained;
```

This function returns a SQL parameter value. Typically used to retrieve values for `OUT` binds of an executed SQL or PL/SQL statement.

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.

**Returns:** The parameter value.

### `get_parameter_interval_y2m (function)`

```plsql
function get_parameter_interval_y2m(
    p_parameters      in t_parameters,
    p_name            in varchar2 ) return yminterval_unconstrained;
```

This function returns a SQL parameter value. Typically used to retrieve values for `OUT` binds of an executed SQL or PL/SQL statement.

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.

**Returns:** The parameter value.

### `get_parameter_number (function)`

```plsql
function get_parameter_number(
    p_parameters      in t_parameters,
    p_name            in varchar2 ) return number;
```

This function returns a SQL parameter value. Typically used to retrieve values for `OUT` binds of an executed SQL or PL/SQL statement.

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.

**Returns:** The parameter value.

### `get_parameter_timestamp (function)`

```plsql
function get_parameter_timestamp(
    p_parameters      in t_parameters,
    p_name            in varchar2 ) return timestamp;
```

This function returns a SQL parameter value. Typically used to retrieve values for `OUT` binds of an executed SQL or PL/SQL statement.

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.

**Returns:** The parameter value.

### `get_parameter_timestamp_ltz (function)`

```plsql
function get_parameter_timestamp_ltz(
    p_parameters      in t_parameters,
    p_name            in varchar2 ) return timestamp with local time zone;
```

This function returns a SQL parameter value. Typically used to retrieve values for `OUT` binds of an executed SQL or PL/SQL statement.

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.

**Returns:** The parameter value.

### `get_parameter_timestamp_tz (function)`

```plsql
function get_parameter_timestamp_tz(
    p_parameters      in t_parameters,
    p_name            in varchar2 ) return timestamp with time zone;
```

This function returns a SQL parameter value. Typically used to retrieve values for `OUT` binds of an executed SQL or PL/SQL statement.

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.

**Returns:** The parameter value.

### `get_parameter_varchar2 (function)`

```plsql
function get_parameter_varchar2(
    p_parameters      in t_parameters,
    p_name            in varchar2,
    p_format_mask     in varchar2 default null ) return varchar2;
```

This function returns a SQL parameter value. Typically used to retrieve values for `OUT` binds of an executed SQL or PL/SQL statement.

**Parameters**

- `p_parameters`: SQL parameter array.
- `p_name`: Parameter name.
- `p_format_mask`: If the parameter is of a `DATE` or `TIMESTAMP` data type, the `p_format_mask` parameter denotes which format mask to use to get the `VARCHAR2` representation.

**Returns:** The parameter value.

### `get_row_version_checksum (function)`

```plsql
function get_row_version_checksum(
    p_context     in t_context ) return varchar2;
```

This function returns the row version checksum for the current row. This is either a specific column (when designated as "checksum column") or a calculated checksum from all column values. The checksum can be used for Lost Update detection in subsequent DML…

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** The row version checksum for the current row.

### `get_sdo_geometry (function)`

```plsql
function get_sdo_geometry (
    p_context    in t_context,
    p_column_idx in pls_integer ) return mdsys.sdo_geometry;
```

### `get_sdo_geometry (function)`

```plsql
function get_sdo_geometry (
    p_context    in t_context,
    p_column_name in varchar2 ) return mdsys.sdo_geometry;
```

### `get_timestamp (function)`

```plsql
function get_timestamp (
    p_context    in t_context,
    p_column_idx in pls_integer ) return timestamp;
```

### `get_timestamp (function)`

```plsql
function get_timestamp (
    p_context    in t_context,
    p_column_name in varchar2 ) return timestamp;
```

### `get_timestamp_ltz (function)`

```plsql
function get_timestamp_ltz (
    p_context    in t_context,
    p_column_idx in pls_integer ) return timestamp with local time zone;
```

### `get_timestamp_ltz (function)`

```plsql
function get_timestamp_ltz (
    p_context    in t_context,
    p_column_name in varchar2 ) return timestamp with local time zone;
```

### `get_timestamp_tz (function)`

```plsql
function get_timestamp_tz (
    p_context    in t_context,
    p_column_idx in pls_integer ) return timestamp with time zone;
```

### `get_timestamp_tz (function)`

```plsql
function get_timestamp_tz (
    p_context    in t_context,
    p_column_name in varchar2 ) return timestamp with time zone;
```

### `get_total_row_count (function)`

```plsql
function get_total_row_count (
    p_context in t_context ) return number;
```

This function returns a query context total result row count. If unknown (for REST Sources), `NULL` is returned.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** The total row count; `NULL` if unknown.

### `get_varchar2 (function)`

```plsql
function get_varchar2 (
    p_context     in t_context,
    p_column_idx  in pls_integer ) return varchar2;
```

Getter functions to retrieve column values from a context.

**Parameters**

- `p_context`: context object obtained with one of the OPEN_ functions
- `p_column_idx`: column index

**Returns:** column value as specific data type

### `get_varchar2 (function)`

```plsql
function get_varchar2 (
    p_context     in t_context,
    p_column_name in varchar2 ) return varchar2;
```

### `has_error (function)`

```plsql
function has_error(
    p_context               in t_context) return boolean;
```

This function returns `TRUE` when DML execution for the current row led to an error, and `FALSE` when not.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

### `has_more_array_rows (function)`

```plsql
function has_more_array_rows(
    p_context in t_context )
    return boolean;
```

This function returns whether the current array has more children. Can only be called when being within an array column; otherwise an error is raised.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** `TRUE`, if successful; `FALSE`, if the end of the result set has been reached.

### `has_more_rows (function)`

```plsql
function has_more_rows (
    p_context in t_context ) return boolean;
```

This function returns whether the data source has more data after fetching `p_max_rows`. Note that this function only returns a value after the `NEXT_ROW` loop has finished. Only then we can know that there is more data to fetch than we actually requested.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** `TRUE`, if there is more data, `FALSE` otherwise. `NULL` if no "more data detection" was requested.

### `is_group_end (function)`

```plsql
function is_group_end(
    p_context in t_context )
    return boolean;
```

This function returns whether an end of group was found. Group columns must not be NULL.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** `TRUE`, if successful; `FALSE`, if no group change was found.

### `is_remote_sql_auth_valid (function)`

```plsql
function is_remote_sql_auth_valid(
    p_server_static_id  in  varchar2 ) return boolean;
```

This function checks whether the current authentication credentials are correct for the given REST Enabled SQL instance.

**Parameters**

- `p_server_static_id`: Static ID of the REST enabled SQL instance.

**Returns:** `TRUE`, when credentials are correct, `FALSE` otherwise.

### `next_array_row (function)`

```plsql
function next_array_row(
    p_context in t_context ) return boolean;
```

This function advances the array cursor by one row. Can only be called within an array column; otherwise an error is raised.

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** `TRUE`, if successful; `FALSE`, if the end of the result set has been reached.

### `next_row (function)`

```plsql
function next_row(
    p_context in t_context ) return boolean;
```

This function advances the cursor of an open query or DML context, after execution, by one row. For a REST Data Source returning their data page-wise, additional pages are being fetched transparently. This function can be used in `WHILE` loops to walk…

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.

**Returns:** `TRUE`, if successful; `FALSE`, if the end of the result set has been reached.

### `open_array (procedure)`

```plsql
procedure open_array(
    p_context               in t_context,
    p_column_name           in varchar2 );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the array column to add a row for.

### `open_array (procedure)`

```plsql
procedure open_array(
    p_context               in t_context,
    p_column_position       in pls_integer );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.

### `open_duality_view_dml_context (function)`

```plsql
function open_duality_view_dml_context (
    p_static_id             in varchar2,
    p_array_column_name     in varchar2                default null,
    p_columns               in t_columns               default c_empty_columns,
    p_lost_update_detection in t_lost_update_detection default null )
    return t_context;
```

This procedure opens a DML context based on a Duality View Source.

**Parameters**

- `p_static_id`: Static ID of the Duality View Source to use.
- `p_array_column_name`: Name of an array column within the REST Source data profile.
- `p_columns`: DML columns to pass to the data source
- `p_lost_update_detection`: Lost-update detection type. Use `c_lost_update_*` constants.

**Returns:** The context object representing the DML handle.

### `open_json_source_dml_context (function)`

```plsql
function open_json_source_dml_context (
    p_static_id             in varchar2,
    p_array_column_name     in varchar2                default null,
    p_columns               in t_columns               default c_empty_columns,
    p_lost_update_detection in t_lost_update_detection default null )
    return t_context;
```

This procedure opens a DML context based on a JSON Source.

**Parameters**

- `p_static_id`: Static ID of the JSON Source to use.
- `p_array_column_name`: Name of an array column within the REST Source data profile.
- `p_columns`: DML columns to pass to the data source
- `p_lost_update_detection`: Lost-update detection type. Use `c_lost_update_*` constants.

**Returns:** The context object representing the DML handle.

### `open_local_dml_context (function)`

```plsql
function open_local_dml_context (
    p_columns                in t_columns               default c_empty_columns,
    p_query_type             in t_query_type,
    p_table_owner            in varchar2                default null,
    p_table_name             in varchar2                default null,
    p_where_clause           in varchar2                default null,
    p_sql_query              in varchar2                default null,
    p_function_body          in varchar2                default null,
    p_function_body_language in t_language              default c_lang_plsql,
    p_plsql_function_body    in varchar2                default null,
    p_with_check_option      in boolean                 default true,
    p_optimizer_hint         in varchar2                default null,
    p_dml_table_owner        in varchar2                default null,
    p_dml_table_name         in varchar2                default null,
    p_dml_plsql_code         in varchar2                default null,
    p_lost_update_detection  in t_lost_update_detection default null,
    p_lock_rows              in t_lock_rows             default null,
    p_lock_plsql_code        in varchar2                default null,
    p_sql_parameters         in t_parameters            default c_empty_parameters ) return t_context;
```

This function opens a DML context based on a local database.

**Parameters**

- `p_columns`: DML columns to pass to the data source.
- `p_query_type`: Indicates the type of the data source. Use `c_query_type_*` constants.
- `p_table_owner`: For query type TABLE: Table owner.
- `p_table_name`: For query type TABLE: Table name.
- `p_where_clause`: For query type TABLE: where clause.
- `p_sql_query`: For query type SQL QUERY: the query. Note that the SQL Query must produce an updatable result for the DML to succeed.
- `p_function_body`: Function body which returns the SQL query. Note that the SQL Query must produce an updatable result for the DML to succeed.
- `p_function_body_language`: Programming language used for `p_function_body`. Use `c_lang_*` constants.
- `p_plsql_function_body`: This parameter is deprecated. Use `p_function_body`instead.
- `p_with_check_option`: Specify whether the "WITH CHECK OPTION" should be used for the data source. If set to `TRUE` (default), `INSERTED` or `UPDATED` rows cannot violate the where clause.
- `p_optimizer_hint`: Optimizer hints to be added to the DML clause.
- `p_dml_table_owner`: When set, DML statements will be executed against this table.
- `p_dml_table_name`: When set, DML statements will be executed against this table.
- `p_dml_plsql_code`: Custom PL/SQL code to be executed instead of generated DML statements.
- `p_lost_update_detection`: Lost-update detection type. Use `c_lost_update_*`constants.
- `p_lock_rows`: Specify whether to lock the rows for the (short) time frame between the lost update detection and the actual DML statement. Use constants `c_lock_rows_*`.
- `p_lock_plsql_code`: Custom PL/SQL code to be used to lock the rows.
- `p_sql_parameters`: Bind variables to be used.

**Returns:** The context object representing the DML handle.
