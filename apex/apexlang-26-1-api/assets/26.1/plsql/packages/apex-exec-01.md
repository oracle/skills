# APEX_EXEC routines, part 1

[API index](./apex-exec.md) · Source `core/wwv_flow_exec_api.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_EXEC](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_EXEC.html).

### `add_column (procedure)`

```plsql
procedure add_column(
    p_columns              in out nocopy t_columns,
    p_column_name          in            varchar2,
    p_data_type            in            t_data_type default null,
    p_sql_expression       in            varchar2    default null,
    p_format_mask          in            varchar2    default null,
    p_is_primary_key       in            boolean     default false,
    p_is_query_only        in            boolean     default false,
    p_is_returning         in            boolean     default false,
    p_is_checksum          in            boolean     default false,
    p_parent_column_path   in            varchar2    default null );
```

This procedure adds a column to the columns collection. Columns collections can be passed to the `OPEN_*_CONTEXT` calls in order to request only a subset of columns. This is particularly useful for REST Data Sources without a SQL statement. If no or an empty…

**Parameters**

- `p_columns`: The columns array.
- `p_column_name`: The column name.
- `p_data_type`: The column data type.
- `p_sql_expression`: SQL expression used to derive a column from other columns.
- `p_format_mask`: Format mask to use for this .
- `p_is_primary_key`: Whether this is a primary key column (default `FALSE`).
- `p_is_query_only`: Query only columns are not written in a DML context (default `FALSE`).
- `p_is_returning`: Whether to retrieve the `RETURNING` column after DML has been executed (default `FALSE`).
- `p_is_checksum`: Whether this is a checksum (row version) column (default `FALSE`).
- `p_parent_column_path`: Path to the parent column to look the index up within. Use dot syntax for deeper levels of hierarchy, e.g. `CUSTOMERS.ORDERS`. Currently only supported for DML on REST Data Sources.

### `add_dml_array_row (procedure)`

```plsql
procedure add_dml_array_row(
    p_context               in t_context,
    p_column_name           in varchar2        default null,
    p_operation             in t_dml_operation default null );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_name`: Name of the array column (must exist within the current context) to add a new row for.
- `p_operation`: DML operation to be executed on this row. Use constants `c_dml_operation_*`. If omitted, the child row inherits the operation from its parent.

### `add_dml_array_row (procedure)`

```plsql
procedure add_dml_array_row(
    p_context               in t_context,
    p_column_position       in pls_integer,
    p_operation             in t_dml_operation default null );
```

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_column_position`: Position of the column to set the value for within the DML context.
- `p_operation`: DML operation to be executed on this row. Use constants `c_dml_operation_*`. If omitted, the child row inherits the operation from its parent.

### `add_dml_row (procedure)`

```plsql
procedure add_dml_row(
    p_context               in t_context,
    p_operation             in t_dml_operation );
```

This procedure adds one row to the DML context. To be called after the `OPEN_DML_CONTEXT` and before the `EXECUTE_DML` procedures. This procedure can be called multiple times to process multiple rows. All columns of the new row are initialized with `NULL`.…

**Parameters**

- `p_context`: Context object obtained with one of the `OPEN_` functions.
- `p_operation`: DML operation to be executed on this row. Use `c_dml_operation_*` constants.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_value             in            varchar2,
    p_null_result       in            boolean     default false,
    p_is_case_sensitive in            boolean     default true,
    p_data_type         in            t_data_type default c_data_type_varchar2 );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_value`: Value for filters requiring one value (for example, equals or greater than).
- `p_null_result`: Result to return when the actual column value is `NULL`.
- `p_is_case_sensitive`: Whether this filter should work case-sensitive or not.
- `p_data_type`: Data type of the column to apply this filter on.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_from_value        in            varchar2,
    p_to_value          in            varchar2,
    p_null_result       in            boolean default false,
    p_is_case_sensitive in            boolean default true );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_from_value`: Lower value for filters requiring a range (for example, between).
- `p_to_value`: Upper value for filters requiring a range (for example, between).
- `p_null_result`: Result to return when the actual column value is `NULL`.
- `p_is_case_sensitive`: Internal: This parameter value has no effect

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_values            in            wwv_flow_t_varchar2,
    p_buckets           in            t_filter_buckets default c_empty_filter_buckets,
    p_null_result       in            boolean          default false,
    p_is_case_sensitive in            boolean          default true );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_values`: Value array for `IN` or `NOT IN` filters.
- `p_buckets`: Internal:
- `p_null_result`: Result to return when the actual column value is `NULL`.
- `p_is_case_sensitive`: Internal: This parameter value has no effect

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_value             in            number,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_value`: Value for filters requiring one value (for example, equals or greater than).
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_from_value        in            number,
    p_to_value          in            number,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_from_value`: Lower value for filters requiring a range (for example, between).
- `p_to_value`: Upper value for filters requiring a range (for example, between).
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_values            in            wwv_flow_t_number,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_values`: Value array for `IN` or `NOT IN` filters.
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_value             in            date,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_value`: Value for filters requiring one value (for example, equals or greater than).
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_from_value        in            date,
    p_to_value          in            date,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_from_value`: Lower value for filters requiring a range (for example, between).
- `p_to_value`: Upper value for filters requiring a range (for example, between).
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_value             in            timestamp,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_value`: Value for filters requiring one value (for example, equals or greater than).
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_from_value        in            timestamp,
    p_to_value          in            timestamp,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_from_value`: Lower value for filters requiring a range (for example, between).
- `p_to_value`: Upper value for filters requiring a range (for example, between).
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_value             in            timestamp with time zone,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_value`: Value for filters requiring one value (for example, equals or greater than).
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_from_value        in            timestamp with time zone,
    p_to_value          in            timestamp with time zone,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_from_value`: Lower value for filters requiring a range (for example, between).
- `p_to_value`: Upper value for filters requiring a range (for example, between).
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_value             in            timestamp with local time zone,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_value`: Value for filters requiring one value (for example, equals or greater than).
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_from_value        in            timestamp with local time zone,
    p_to_value          in            timestamp with local time zone,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_from_value`: Lower value for filters requiring a range (for example, between).
- `p_to_value`: Upper value for filters requiring a range (for example, between).
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_interval          in            pls_integer,
    p_interval_type     in            t_filter_interval_type,
    p_null_result       in            boolean     default false,
    p_data_type         in            t_data_type default c_data_type_date );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_interval`: Interval for date filters (for example, last X months).
- `p_interval_type`: Interval type for date filters (months, dates).
- `p_null_result`: Result to return when the actual column value is `NULL`.
- `p_data_type`: Data type of the column to apply this filter on.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_search_columns    in            t_columns,
    p_is_case_sensitive in            boolean           default false,
    p_value             in            varchar2,
    p_search_operator   in            t_search_operator default c_search_contains_instr,
    p_tokenize          in            boolean           default null );
```

**Parameters**

- `p_filters`: Filters array.
- `p_search_columns`: List of columns to apply the row search filter on.
- `p_is_case_sensitive`: Whether this filter should work case-sensitive or not.
- `p_value`: Value for filters requiring one value (for example, equals or greater than).
- `p_search_operator`: Internal:
- `p_tokenize`: Whether to tokenize a row search term to individual words.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_sql_expression    in            varchar2 );
```

**Parameters**

- `p_filters`: Filters array.
- `p_sql_expression`: Generic SQL expression to use as filter.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_value             in            varchar2,
    p_data_type         in            t_data_type,
    p_format_mask       in            varchar2,
    p_null_result       in            boolean  default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_value`: Value for filters requiring one value (for example, equals or greater than).
- `p_data_type`: Data type of the column to apply this filter on.
- `p_format_mask`
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_from_value        in            varchar2,
    p_to_value          in            varchar2,
    p_data_type         in            t_data_type,
    p_format_mask       in            varchar2,
    p_null_result       in            boolean default false );
```

**Parameters**

- `p_filters`: Filters array.
- `p_filter_type`: Type of filter - use one of the `t_filter_type` constants.
- `p_column_name`: Column to apply this filter on.
- `p_from_value`: Lower value for filters requiring a range (for example, between).
- `p_to_value`: Upper value for filters requiring a range (for example, between).
- `p_data_type`: Data type of the column to apply this filter on.
- `p_format_mask`
- `p_null_result`: Result to return when the actual column value is `NULL`.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters             in out nocopy t_filters,
    p_text_column_name    in            varchar2,
    p_text_query_function in            varchar2,
    p_value               in            varchar2 );
```

**Parameters**

- `p_filters`: Filters array.
- `p_text_column_name`: Column name for the SQL contains expression when using Oracle TEXT or Ubiquitous Database Search.
- `p_text_query_function`: Function to be used for the SQL contains expression when using Oracle TEXT or Ubiquitous Database Search.
- `p_value`: Value for filters requiring one value (for example, equals or greater than).

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters             in out nocopy t_filters,
    p_search_index_owner  in            varchar2,
    p_search_index_table  in            varchar2,
    p_text_column_name    in            varchar2,
    p_text_query_function in            varchar2,
    p_value               in            varchar2 );
```

**Parameters**

- `p_filters`: Filters array.
- `p_search_index_owner`: For Ubiquitous Database Search, to apply a filter for the Ubiquitous Search index source owner.
- `p_search_index_table`: For Ubiquitous Database Search, to apply a filter for the Ubiquitous Search index source name.
- `p_text_column_name`: Column name for the SQL contains expression when using Oracle TEXT or Ubiquitous Database Search.
- `p_text_query_function`: Function to be used for the SQL contains expression when using Oracle TEXT or Ubiquitous Database Search.
- `p_value`: Value for filters requiring one value (for example, equals or greater than).

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            varchar2,
    p_value             in            mdsys.sdo_geometry,
    p_param             in            varchar2 default null );
```

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters             in out nocopy t_filters,
    p_vector_column_name  in            varchar2,
    p_vector_search_type  in            t_vector_search_type   default c_vector_search_exact,
    p_distance_metric     in            t_vector_distance_type default c_vector_distance_euclidean,
    p_target_accuracy     in            number                 default null,
    p_max_results         in            number,
    p_max_dist            in            number                 default null,
    p_search_vector       in            vector );
```

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_filters           in out nocopy t_filters,
    p_filter_type       in            t_filter_type,
    p_column_name       in            t_column_name,
    p_value             in            boolean,
    p_null_result       in            boolean default false );
```

### `add_order_by (procedure)`

```plsql
procedure add_order_by (
    p_order_bys         in out nocopy t_order_bys,
    p_position          in            pls_integer,
    p_direction         in            t_order_direction default c_order_asc,
    p_order_nulls       in            t_order_nulls     default null );
```

**Parameters**

- `p_order_bys`: Order by collection.
- `p_position`: References a column of the provided data source by position.
- `p_direction`: Defines if the column is sorted ascending or descending. Use constants `c_order_*`.
- `p_order_nulls`: Defines if `NULL` data sorts to the bottom or top. Use constants `c_order_nulls_*`. Use `NULL`(default) for automatic handling based on the sort direction.

### `add_order_by (procedure)`

```plsql
procedure add_order_by (
    p_order_bys         in out nocopy t_order_bys,
    p_column_name       in            t_column_name,
    p_direction         in            t_order_direction default c_order_asc,
    p_order_nulls       in            t_order_nulls     default null );
```

**Parameters**

- `p_order_bys`: Order by collection.
- `p_column_name`: References a column name or alias of the provided data source.
- `p_direction`: Defines if the column is sorted ascending or descending. Use constants `c_order_*`.
- `p_order_nulls`: Defines if `NULL` data sorts to the bottom or top. Use constants `c_order_nulls_*`. Use `NULL`(default) for automatic handling based on the sort direction.
