# APEX_EXEC routines, part 4

[API index](./apex-exec.md) · Source `core/wwv_flow_exec_api.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_EXEC](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_EXEC.html).

### `open_query_context (function)`

```plsql
function open_query_context (
    p_columns                     in t_columns        default c_empty_columns,
    p_filters                     in t_filters        default c_empty_filters,
    p_order_bys                   in t_order_bys      default c_empty_order_bys,
    p_aggregation                 in t_aggregation    default c_empty_aggregation,
    p_control_break               in t_control_break  default c_empty_control_break,
    p_first_row                   in number           default null,
    p_max_rows                    in number           default null,
    p_total_row_count             in boolean          default false,
    p_total_row_count_limit       in number           default null,
    p_select_all_query_cols       in boolean          default false,
    p_component_sql               in varchar2         default null,
    p_use_region_filters_orderbys in boolean          default true,
    p_sql_parameters              in t_parameters     default c_empty_parameters,
    p_set_session_state           in boolean          default false
    ) return t_context;
```

**Parameters**

- `p_columns`: Columns to be selected from the data source.
- `p_filters`: Filters to be passed to the query context.
- `p_order_bys`: Order by expressions to be passed to the query context.
- `p_aggregation`: Aggregation (`GROUP BY`, `DISTINCT`) to apply on top of the query.
- `p_control_break`: Whether to return control breaks when looping trough the context data.
- `p_first_row`: First row to be fetched from the result set.
- `p_max_rows`: Maximum amount of rows to be fetched.
- `p_total_row_count`: Whether to determine the total row count.
- `p_total_row_count_limit`: Upper boundary for the total row count computation.
- `p_select_all_query_cols`: When set to `TRUE`, the columns passed in `p_columns` will be selected *in addition* to the columns of the data source. Useful to compute derived values.
- `p_component_sql`: SQL query which wraps the data source - typically used to apply SQL functions on the data returned by the data source. In this SQL query, use the `APEX_EXEC.C_DATA_SOURCE_TABLE_NAME` constant as the table name for the…
- `p_use_region_filters_orderbys`: Whether to respect order by clauses and filters coming from the current execution context, like order by items or faceted search filters. When performing a single-row or primary-key based query, turn this off.
- `p_sql_parameters`: Bind variables to be used.
- `p_set_session_state`: Whether to automatically populate session state with the current row values when `NEXT_ROW` is called.

**Returns:** The context object representing a "cursor" for the query.

### `open_query_context (function)`

```plsql
function open_query_context(
    p_location               in wwv_flow_exec_api.t_location,
    p_table_owner            in varchar2                       default null,
    p_table_name             in varchar2                       default null,
    p_where_clause           in varchar2                       default null,
    p_match_clause           in varchar2                       default null,
    p_columns_clause         in varchar2                       default null,
    p_order_by_clause        in varchar2                       default null,
    p_include_rowid_column   in boolean                        default false,
    p_sql_query              in varchar2                       default null,
    p_function_body          in varchar2                       default null,
    p_function_body_language in t_language                     default c_lang_plsql,
    p_plsql_function_body    in varchar2                       default null,
    p_optimizer_hint         in varchar2                       default null,
    p_server_static_id       in varchar2                       default null,
    p_module_static_id       in varchar2                       default null,
    p_web_src_parameters     in t_parameters                   default c_empty_parameters,
    p_external_filter_expr   in varchar2                       default null,
    p_external_order_by_expr in varchar2                       default null,
    p_sql_parameters         in t_parameters                   default c_empty_parameters,
    p_auto_bind_items        in boolean                        default true,
    p_columns                in t_columns                      default c_empty_columns,
    p_filters                in t_filters                      default c_empty_filters,
    p_order_bys              in t_order_bys                    default c_empty_order_bys,
    p_aggregation            in t_aggregation                  default c_empty_aggregation,
    p_control_break          in t_control_break                default c_empty_control_break,
    p_post_process_type      in t_post_processing              default null,
    p_first_row              in number                         default null,
    p_max_rows               in number                         default null,
    p_total_row_count        in boolean                        default false,
    p_total_row_count_limit  in number                         default null,
    p_supports_binary_number in boolean                        default false,
    p_array_column_name      in varchar2                       default null,
    p_duality_view_static_id in varchar2                       default null,
    p_json_source_static_id  in varchar2                       default null )
    return t_context;
```

**Parameters**

- `p_location`: Location to open the query context for. Can be local database, remote database, or Rest Data Source. Use `c_location_*` constants.
- `p_table_owner`: Table owner when query type TABLE is used.
- `p_table_name`: Table name when query type TABLE is used.
- `p_where_clause`: Where clause to append when query types TABLE or GRAPH is used.
- `p_match_clause`: Match clause to append when query type GRAPH is used.
- `p_columns_clause`: Columns clause to append when query type GRAPH is used.
- `p_order_by_clause`: Order by clause to append when query type TABLE is used.
- `p_include_rowid_column`: Add the `ROWID` column to the `SELECT` list when query type `TABLE` is used. Defaults to `FALSE`.
- `p_sql_query`: SQL Query to execute when query type `SQL Query` is used.
- `p_function_body`: Function body returning SQL query.
- `p_function_body_language`: Programming language used for `p_function_body`. Use `c_lang_*` constants.
- `p_plsql_function_body`: Deprecated. Use `p_function_body` instead.
- `p_optimizer_hint`: Optimizer hint to be applied to the most outer SQL query generated by APEX.
- `p_server_static_id`: Static ID of the Remote Server, when REST Enabled SQL is used, i.e. when `c_location_remote_db` has been used for `p_location`.
- `p_module_static_id`: Static ID of the REST Data Source, i.e. when `c_location_rest_source` has been used for `p_location`.
- `p_web_src_parameters`: Parameters to be passed to a REST Data Source.
- `p_external_filter_expr`: External filter expression to be passed to a REST Data Source.
- `p_external_order_by_expr`: External order by expression to be passed to a REST Data Source.
- `p_sql_parameters`: Additional bind variables to be used for the SQL query.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_columns`: Columns to be selected.
- `p_filters`: Filters to be passed to the query context.
- `p_order_bys`: Order by expressions to be passed to the query context.
- `p_aggregation`: Aggregation (`GROUP BY`, `DISTINCT`) to apply on top of the query.
- `p_control_break`: Whether to return control breaks when looping trough the context data.
- `p_post_process_type`: Type of post processing to be applied to the REST Data Source result data. Use `c_postprocess_*`constants.
- `p_first_row`: First row to be fetched from the result set.
- `p_max_rows`: Maximum amount of rows to be fetched.
- `p_total_row_count`: Whether to determine the total row count.
- `p_total_row_count_limit`: Upper boundary for total row count computation.
- `p_supports_binary_number`: Whether to return BINARY NUMBER columns as `c_data_type_binary_number` instead of c_data_type_number.
- `p_array_column_name`: Name of an array column within the REST Source data profile.
- `p_duality_view_static_id`: Static ID of the Duality View Source.
- `p_json_source_static_id`: Static ID of the JSON Source.

**Returns:** The context object representing a "cursor" for the source query.

### `open_remote_dml_context (function)`

```plsql
function open_remote_dml_context (
    p_server_static_id       in varchar2,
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

This function opens a DML context based on a remote database.

**Parameters**

- `p_server_static_id`: Static ID of the ORDS REST Enabled SQL Instance.
- `p_columns`: DML columns to pass to the data source.
- `p_query_type`: Indicates the type of the data source. Use `c_query_type_*` constants.
- `p_table_owner`: For query type TABLE: Table owner.
- `p_table_name`: For query type TABLE: Table name.
- `p_where_clause`: For query type TABLE: where clause.
- `p_sql_query`: For query type SQL QUERY: the query. Note that the SQL Query must produce an updatable result for the DML to succeed.
- `p_function_body`: Function body which returns the SQL query. Note that the SQL Query must produce an updatable result for the DML to succeed.
- `p_function_body_language`: Programming language used for `p_function_body`. Use `c_lang_*` constants.
- `p_plsql_function_body`: This parameter is deprecated. Use `p_function_body` instead.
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

### `open_remote_sql_query (function)`

```plsql
function open_remote_sql_query(
    p_server_static_id      in varchar2,
    p_sql_query             in varchar2,
    p_sql_parameters        in t_parameters default c_empty_parameters,
    p_auto_bind_items       in boolean      default true,
    p_columns               in t_columns    default c_empty_columns,
    p_first_row             in number       default null,
    p_max_rows              in number       default null,
    p_total_row_count       in boolean      default false,
    p_total_row_count_limit in number       default null )
    return t_context;
```

This function opens a query context and executes the provided SQL query on the ORDS REST Enabled SQL instance.

**Parameters**

- `p_server_static_id`: Static ID of the ORDS REST Enabled SQL Instance.
- `p_sql_query`: SQL Query to execute.
- `p_sql_parameters`: Bind variables to pass to the remote server.
- `p_auto_bind_items`: Whether to auto-bind all page items.
- `p_columns`: Columns to return from the SQL query.
- `p_first_row`: First row to be fetched from the result set.
- `p_max_rows`: Maximum amount of rows to be fetched.
- `p_total_row_count`: Whether to determine the total row count.
- `p_total_row_count_limit`: Upper boundary for total row count computation.

**Returns:** The context object representing a "cursor" for the REST Enabled SQL query.

### `open_rest_source_dml_context (function)`

```plsql
function open_rest_source_dml_context (
    p_static_id             in varchar2,
    p_parameters            in t_parameters            default c_empty_parameters,
    p_columns               in t_columns               default c_empty_columns,
    p_lost_update_detection in t_lost_update_detection default null,
    p_fetch_rows_parameters in t_parameters            default c_empty_parameters,
    p_fetch_row_parameters  in t_parameters            default c_empty_parameters,
    p_insert_row_parameters in t_parameters            default c_empty_parameters,
    p_update_row_parameters in t_parameters            default c_empty_parameters,
    p_delete_row_parameters in t_parameters            default c_empty_parameters,
    p_array_column_name     in varchar2                default null )
    return t_context;
```

This procedure opens a DML context based on a REST Data Source.

**Parameters**

- `p_static_id`: Static ID of the REST Data Source to use. This REST Data Source must have operations defined for at least one of the Insert Rows, Update Rows or Delete rows database actions.
- `p_parameters`: REST Data Source parameter values to be used for all DML operations within this context.
- `p_columns`: DML columns to pass to the data source.
- `p_lost_update_detection`: Lost-update detection type. Use `c_lost_update_*`constants.
- `p_fetch_rows_parameters`: REST Data Source parameter values to use only for the "Fetch Rows" operation within this DML context.
- `p_fetch_row_parameters`: REST Data Source parameter values to use only for the "Fetch Single Row" operation within this DML context.
- `p_insert_row_parameters`: REST Data Source parameter values to use only for the "Update" operation within this DML context.
- `p_update_row_parameters`: REST Data Source parameter values to use only for the "Insert" operation within this DML context.
- `p_delete_row_parameters`: REST Data Source parameter values to use only for the "Delete" operation within this DML context.
- `p_array_column_name`: Name of an array column within the REST Source data profile.

**Returns:** The context object representing the DML handle.

### `open_rest_source_query (function)`

```plsql
function open_rest_source_query(
    p_static_id              in varchar2,
    p_parameters             in t_parameters     default c_empty_parameters,
    p_filters                in t_filters        default c_empty_filters,
    p_order_bys              in t_order_bys      default c_empty_order_bys,
    p_aggregation            in t_aggregation    default c_empty_aggregation,
    p_control_break          in t_control_break  default c_empty_control_break,
    p_columns                in t_columns        default c_empty_columns,
    p_external_filter_expr   in varchar2         default null,
    p_external_order_by_expr in varchar2         default null,
    p_first_row              in number           default null,
    p_max_rows               in number           default null,
    p_total_row_count        in boolean          default false,
    p_array_column_name      in varchar2         default null )
    return t_context;
```

This function opens a REST Data Source query context. Based on the provided REST Source static ID, the operation matched to the `FETCH_COLLECTION` database operation will be selected.

**Parameters**

- `p_static_id`: Static ID of the REST Data Source to invoke.
- `p_parameters`: Parameter values to be passed to the REST Data Source.
- `p_filters`: Filters to be passed to the REST Data Source.
- `p_order_bys`: Order by expressions to be passed to the REST Data Source
- `p_aggregation`: Aggregation (`GROUP BY`, `DISTINCT`) to apply on top of the query.
- `p_control_break`: Whether to return control breaks when looping trough the context data.
- `p_columns`: Columns to be selected from the REST Data Source.
- `p_external_filter_expr`: Filter expression to be passed 1:1 to the external web service. Depends on the actual web service being used.
- `p_external_order_by_expr`: Order by expression to be passed 1:1 to the external web service. Depends on the actual web service being used.
- `p_first_row`: First row to be fetched from the Data Source.
- `p_max_rows`: Maximum amount of rows to be fetched from the Data Source.
- `p_total_row_count`: Whether to determine the total row count (only supported when the `allow fetch all rows` attribute is set to `Yes`).
- `p_array_column_name`: Name of an Array column within the REST Source data profile.

**Returns:** The context object representing a "cursor" for the REST Data Source query.

### `open_web_source_dml_context (function), deprecated`

```plsql
function open_web_source_dml_context (
    p_module_static_id      in varchar2,
    p_parameters            in t_parameters            default c_empty_parameters,
    p_columns               in t_columns               default c_empty_columns,
    p_lost_update_detection in t_lost_update_detection default null,
    p_array_column_name     in varchar2                default null )
    return t_context;
```

Use `OPEN_REST_SOURCE_DML_CONTEXT` instead. This procedure opens a DML context based on a REST Data Source.

**Parameters**

- `p_module_static_id`: Static ID of the web source module to use. This web source module must have operations defined for at least one of the Insert Rows, Update Rows or Delete rows database actions.
- `p_parameters`: Web Source parameter values to be used for all DML operations within this context.
- `p_columns`: DML columns to pass to the data source.
- `p_lost_update_detection`: Lost-update detection type. Use `c_lost_update_*`constants.
- `p_array_column_name`: Name of an array column within the REST Source data profile.

**Returns:** The context object representing the DML handle.

### `open_web_source_query (function), deprecated`

```plsql
function open_web_source_query(
    p_module_static_id       in varchar2,
    p_parameters             in t_parameters     default c_empty_parameters,
    p_filters                in t_filters        default c_empty_filters,
    p_order_bys              in t_order_bys      default c_empty_order_bys,
    p_aggregation            in t_aggregation    default c_empty_aggregation,
    p_control_break          in t_control_break  default c_empty_control_break,
    p_columns                in t_columns        default c_empty_columns,
    p_external_filter_expr   in varchar2         default null,
    p_external_order_by_expr in varchar2         default null,
    p_first_row              in number           default null,
    p_max_rows               in number           default null,
    p_total_row_count        in boolean          default false,
    p_array_column_name      in varchar2         default null )
    return t_context;
```

Use `OPEN_REST_SOURCE_QUERY` instead. This function opens a Web Source query context. Based on the provided web source static ID, the operation matched to the `FETCH_COLLECTION` database operation…

**Parameters**

- `p_module_static_id`: Static ID of the web source module to invoke.
- `p_parameters`: Parameter values to be passed to the web source.
- `p_filters`: Filters to be passed to the web source.
- `p_order_bys`: Order by expressions to be passed to the web source.
- `p_aggregation`: Aggregation (`GROUP BY`, `DISTINCT`) to apply on top of the query.
- `p_control_break`: Whether to return control breaks when looping trough the context data.
- `p_columns`: Columns to be selected from the web source.
- `p_external_filter_expr`: Filter expression to be passed 1:1 to the external web service. Depends on the actual web service being used.
- `p_external_order_by_expr`: Order by expression to be passed 1:1 to the external web service. Depends on the actual web service being used.
- `p_first_row`: First row to be fetched from the Data Source.
- `p_max_rows`: Maximum amount of rows to be fetched from the Data Source.
- `p_total_row_count`: Whether to determine the total row count (only supported when the `allow fetch all rows` attribute is set to `Yes`)
- `p_array_column_name`: Name of an array column within the REST Source data profile.

**Returns:** The context object representing a "cursor" for the web source query.

### `purge_duality_view_cache (procedure)`

```plsql
procedure purge_duality_view_cache(
    p_static_id            in varchar2,
    p_current_session_only in boolean default false );
```

This procedure purges the local cache for a Duality View based on REST Enabled SQL. The Duality View must exist in the current application and is being identified by its static ID. If caching is disabled or no cache entries exist, nothing happens.

**Parameters**

- `p_static_id`: Static ID of the Duality View.
- `p_current_session_only`: Specify `TRUE` if you only want to purge entries that where saved for the current session. Defaults to `FALSE`.

### `purge_json_source_cache (procedure)`

```plsql
procedure purge_json_source_cache(
    p_static_id            in varchar2,
    p_current_session_only in boolean default false );
```

This procedure purges the local cache for a JSON Source based on REST Enabled SQL. The JSON Source must exist in the current application and is being identified by its static ID. If caching is disabled or no cache entries exist, nothing happens.

**Parameters**

- `p_static_id`: Static ID of the JSON Source.
- `p_current_session_only`: Specify `TRUE` if you only want to purge entries that where saved for the current session. Defaults to `FALSE`.

### `purge_rest_source_cache (procedure)`

```plsql
procedure purge_rest_source_cache(
    p_static_id            in varchar2,
    p_current_session_only in boolean default false );
```

This procedure purges the local cache for a REST Data Source. The REST Data source must exist in the current application and is being identified by its static ID. If caching is disabled or no cache entries exist, nothing happens.

**Parameters**

- `p_static_id`: Static ID of the REST Data Source to invoke.
- `p_current_session_only`: Specify `TRUE` to only purge entries that where saved for the current session. Default `FALSE`.
