# APEX_PLUGIN_UTIL routines, part 1

[API index](./apex-plugin-util.md) · Source `core/wwv_flow_plugin_util.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_PLUGIN_UTIL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_PLUGIN_UTIL.html).

### `add_page_item_to_submit (procedure)`

```plsql
procedure add_page_item_to_submit(
    p_page_items_to_submit in out nocopy varchar2,
    p_add_item             in            varchar2 );
```

adds a page item to the list of page items to submit. Does nothing if the item is already part of the list.

### `add_unsafe_html_javascript (procedure)`

```plsql
procedure add_unsafe_html_javascript;
```

Adds the javascript dependencies required by the a-unsafe-html element - The DOMPurify JavaScript library - libraries/apex/component.UnsafeHTML.js

### `build_request_body (procedure)`

```plsql
procedure build_request_body(
    p_request_format       in            wwv_flow_plugin_api.t_data_format,
    p_profile_columns      in            wwv_flow_plugin_api.t_web_source_columns,
    p_values_context       in            wwv_flow_exec_api.t_context,
    p_build_when_empty     in            boolean,
    p_request_body         in out nocopy clob );
```

This procedure builds a request body for a REST Data Source DML request. If a request body template is set, then `#COLUMN#` placeholders will be replaced by the DML context column values. In this case, the request body can be any data format. If no request…

**Parameters**

- `p_request_format`: Request format (JSON or XML).
- `p_profile_columns`: Column meta data (names, data types).
- `p_values_context`: `APEX_EXEC` context object containing DML values.
- `p_build_when_empty`: Whether to build a new request body, if `p_request_body` is empty.
- `p_request_body`: Request body template to perform replacements on.

**Returns:** p_request_body: Request body (substitutions replaced or built from scratch).

### `cleanup_item_names (function)`

```plsql
function cleanup_item_names (
    p_item_names in varchar2 )
    return varchar2;
```

Returns a cleaned up version of a comma delimited string of page- and region column names where all spaces are removed, colons are replaced with a comma and the item names are converted to uppercase. This is important for JavaScript code, because page item…

### `clear_component_values (procedure)`

```plsql
procedure clear_component_values;
```

This procedure clears the component specific Session State set by `APEX_PLUGIN.SET_COMPONENT_VALUES`.

### `current_row_changed (function)`

```plsql
function current_row_changed(
    p_old_row_context       in wwv_flow_exec_api.t_context,
    p_new_row_context       in wwv_flow_exec_api.t_context )
    return boolean;
```

This function determines whether the current row changed between the two contexts. In order to compare the next row within the value context, use `APEX_EXEC.NEXT_ROW` for both contexts.

**Parameters**

- `p_old_row_context`: Values context containing values before the change.
- `p_new_row_context`: Values context containing values after the change.

**Returns:** Whether there is a difference between the rows.

### `db_operation_allowed (function)`

```plsql
function db_operation_allowed(
    p_allowed_operations   in varchar2,
    p_operation            in wwv_flow_plugin_api.t_db_operation,
    p_raise_error          in boolean default true )
    return varchar2;
```

This function checks whether a database operation is allowed (contained in the allowed operations) and either raises an APEX error or returns an error message.

**Parameters**

- `p_allowed_operations`: Allowed operations (U, UD, D).
- `p_operation`: Operation to check for.
- `p_raise_error`: Whether to raise an error if the operation is not allowed (default `TRUE`).

**Returns:** `NULL` if the operation is allowed. An error message if the operation is not allowed and `p_raise_error` is `FALSE`.

### `debug_authentication (procedure)`

```plsql
procedure debug_authentication (
    p_plugin         in wwv_flow_plugin_api.t_plugin,
    p_authentication in wwv_flow_plugin_api.t_authentication );
```

Writes the data of the authentication meta data into the debug output.

### `debug_authorization (procedure)`

```plsql
procedure debug_authorization (
    p_plugin        in wwv_flow_plugin_api.t_plugin,
    p_authorization in wwv_flow_plugin_api.t_authorization );
```

Writes the data of the authorization meta data into the debug output.

### `debug_dynamic_action (procedure)`

```plsql
procedure debug_dynamic_action (
    p_plugin         in wwv_flow_plugin_api.t_plugin,
    p_dynamic_action in wwv_flow_plugin_api.t_dynamic_action );
```

This procedure writes the data of the dynamic action meta data to the debug output if debugging is enabled.

**Parameters**

- `p_plugin`: This is the `p_plugin` parameter of your plug-in function.
- `p_dynamic_action`: This is the `p_dynamic_action` parameter of your plug-in function.

**Example**

```plsql
begin
apex_plugin_util.debug_dynamic_action (
p_plugin         => p_plugin,
p_dynamic_action => p_dynamic_action );
end;
```

### `debug_item (procedure)`

```plsql
procedure debug_item (
    p_plugin in wwv_flow_plugin_api.t_plugin,
    p_item   in wwv_flow_plugin_api.t_item );
```

Writes the data of the page item meta data into the debug output.

### `debug_item_render (procedure)`

```plsql
procedure debug_item_render (
    p_plugin in wwv_flow_plugin_api.t_plugin,
    p_item   in wwv_flow_plugin_api.t_item,
    p_param  in wwv_flow_plugin_api.t_item_render_param );
```

### `debug_page_item (procedure), deprecated`

```plsql
procedure debug_page_item (
    p_plugin    in wwv_flow_plugin_api.t_plugin,
    p_page_item in wwv_flow_plugin_api.t_item );
```

DEPRECATED APIs.

**Parameters**

- `p_plugin`: This is the `p_plugin` parameter of your plug-in function.
- `p_page_item`: This is the `p_page_item` parameter of your plug-in function.

**Deprecated:** 24.2

**Example**

```plsql
apex_plugin_util.debug_page_item (
p_plugin    => p_plugin,
p_page_item => p_page_item );
```

### `debug_page_item (procedure), deprecated`

```plsql
procedure debug_page_item (
    p_plugin              in wwv_flow_plugin_api.t_plugin,
    p_page_item           in wwv_flow_plugin_api.t_item,
    p_value               in varchar2,
    p_is_readonly         in boolean,
    p_is_printer_friendly in boolean );
```

24.2

**Parameters**

- `p_plugin`: This is the `p_plugin` parameter of your plug-in function.
- `p_page_item`: This is the `p_page_item` parameter of your plug-in function.
- `p_value`: This is the `p_value parameter` of your plug-in function
- `p_is_readonly`: This is the `p_is_readonly` parameter of your plug-in function.
- `p_is_printer_friendly`: This is the `p_is_printer_friendly` parameter of your plug-in function.

**Example**

```plsql
apex_plugin_util.debug_page_item (
p_plugin              => p_plugin,
p_page_item           => p_page_item,
p_value               => p_value,
p_is_readonly         => p_is_readonly,
p_is_printer_friendly => p_is_printer_friendly);
```

### `debug_process (procedure)`

```plsql
procedure debug_process (
    p_plugin  in wwv_flow_plugin_api.t_plugin,
    p_process in wwv_flow_plugin_api.t_process );
```

This procedure writes the data of the process meta data to the debug output if debugging is enabled.

**Parameters**

- `p_plugin`: This is the `p_plugin` parameter of your plug-in function.
- `p_process`: This is the `p_process` parameter of your plug-in function.

**Example**

```plsql
begin
apex_plugin_util.debug_process (
p_plugin  => p_plugin,
p_process => p_process );
end;
```

### `debug_region (procedure)`

```plsql
procedure debug_region (
    p_plugin in wwv_flow_plugin_api.t_plugin,
    p_region in wwv_flow_plugin_api.t_region );
```

**Parameters**

- `p_plugin`: This is the `p_plugin` parameter of your plug-in function.
- `p_region`: This is the `p_region` parameter of your plug-in function.

**Example**

```plsql
begin
apex_plugin_util.debug_region (
p_plugin         => p_plugin,
p_region         => p_region );
end;
```

### `debug_region (procedure)`

```plsql
procedure debug_region (
    p_plugin              in wwv_flow_plugin_api.t_plugin,
    p_region              in wwv_flow_plugin_api.t_region,
    p_is_printer_friendly in boolean );
```

**Parameters**

- `p_plugin`: This is the `p_plugin` parameter of your plug-in function.
- `p_region`: This is the `p_region` parameter of your plug-in function.
- `p_is_printer_friendly`: This is the `p_is_printer_friendly` parameter of your plug-in function.

**Example**

```plsql
begin
apex_plugin_util.debug_region (
p_plugin              => p_plugin,
p_region              => p_region,
p_is_printer_friendly => p_is_printer_friendly);
end;
```

### `debug_web_source (procedure)`

```plsql
procedure debug_web_source (
    p_plugin         in wwv_flow_plugin_api.t_plugin,
    p_web_source     in wwv_flow_plugin_api.t_web_source );
```

Writes the data of the web source meta data into the debug output.

### `discover_openapi (procedure)`

```plsql
procedure discover_openapi(
    p_openapi_json   in            clob,
    p_result         in out nocopy wwv_flow_plugin_api.t_web_source_discover_result );
```

Parses a Swagger/OpenAPI JSON document into a t_web_source_discover_result

### `escape (function)`

```plsql
function escape (
    p_value  in varchar2,
    p_escape in boolean )
    return varchar2;
```

This function is used if you have checked the standard attribute "Has Escape Output Attribute" option for your item type plug-in which allows a developer to decide if the output should be escaped or not.

**Parameters**

- `p_value`: This is the value you want to escape depending on the `p_escape` parameter.
- `p_escape`: If set to `TRUE`, the return value is escaped. If set to `FALSE`, the value is not escaped.

### `execute_plsql_code (procedure), deprecated`

```plsql
procedure execute_plsql_code (
    p_plsql_code      in varchar2,
    p_auto_bind_items in boolean     default true,
    p_bind_list       in t_bind_list default c_empty_bind_list );
```

24.2 This functionality is deprecated. Please use `APEX_EXEC.EXECUTE_PLSQL` instead. This procedure executes a PL/SQL code block and performs binding of bind variables in the provided PL/SQL code.…

**Parameters**

- `p_plsql_code`: PL/SQL code to be executed.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.

### `free_sql_handler (procedure)`

```plsql
procedure free_sql_handler (
    p_sql_handler in out nocopy t_sql_handler );
```

Closes the open cursor created by get_sql_handler. p_sql_handler: Record returned by get_sql_handler.

### `get_attribute_as_number (function)`

```plsql
function get_attribute_as_number (
    p_value           in varchar2,
    p_attribute_label in varchar2 default null )
    return number;
```

This function returns the value of a plug-in attribute as a number, taking into account the NLS decimal separator effective for the current database session. Use this function in the plug-in PL/SQL source for custom attributes of type NUMBER instead of the…

**Parameters**

- `p_value`: The value of a custom attribute of type NUMBER.
- `p_attribute_label`: The label of the custom plug-in attribute.

### `get_capabilities (function)`

```plsql
function get_capabilities return wwv_flow_exec_api.t_source_capabilities;
```

Returns the capabilities of current region source/item lov/process source, when it is a web source

### `get_column_no (function)`

```plsql
function get_column_no (
    p_attribute_label   in varchar2,
    p_column_alias      in varchar2,
    p_column_value_list in t_column_list,
    p_is_required       in boolean,
    p_data_type         in varchar2 default c_data_type_varchar2 )
    return pls_integer;
```

Returns the index of the specified column alias in p_column_value_list.

### `get_column_no (function)`

```plsql
function get_column_no (
    p_attribute_label in varchar2,
    p_column_alias    in varchar2,
    p_sql_handler     in t_sql_handler,
    p_is_required     in boolean,
    p_data_type       in varchar2 default c_data_type_varchar2 )
    return pls_integer;
```

Returns the index of the specified column alias in p_sql_handler.

### `get_column_no (function)`

```plsql
function get_column_no (
    p_sql_handler  in t_sql_handler,
    p_column_alias in varchar2 )
    return pls_integer;
```

Returns the index of the specified column alias in p_sql_handler.column_list.

### `get_current_database_type (function)`

```plsql
function get_current_database_type(
    p_remote_server_id in number default null )
    return wwv_flow_exec_api.t_database_type;
```

This function retrieves the database type for the currently active region. If Plug-In developers generate SQL in their code, this information helps to generate correct SQL for the corresponding database type.

**Parameters**

- `p_remote_server_id`: The internal ID of the REST Enabled SQL reference.

**Returns:** This function returns the database vendor for the data source of the currently executed region.

### `get_data (function)`

```plsql
function get_data (
    p_sql_statement      in varchar2,
    p_min_columns        in number,
    p_max_columns        in number,
    p_component_name     in varchar2,
    p_search_type        in varchar2    default null,
    p_search_column_name in varchar2    default null,
    p_search_string      in varchar2    default null,
    p_first_row          in number      default null,
    p_max_rows           in number      default null,
    p_auto_bind_items    in boolean     default true,
    p_bind_list          in t_bind_list default c_empty_bind_list )
    return t_column_value_list;
```

**Parameters**

- `p_sql_statement`: SQL statement used for the lookup.
- `p_min_columns`: Minimum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_max_columns`: Minimum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_component_name`: The name of the page item or report column, ... which is used in case an error has to be displayed.
- `p_search_type`: Use one of the `c_search_*` constants.
- `p_search_column_name`: Column name which should be used to restrict the SQL statement.
- `p_search_string`: Value which should be used to restrict the query.
- `p_first_row`: Skips all rows before the specified row. Can be used for pagination.
- `p_max_rows`: Maximum number of return rows allowed.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.

**Returns:** `t_column_value_list` - Table of `APEX_APPLICATION_GLOBAL.VC_ARR2` indexed by column number.

### `get_data (function)`

```plsql
function get_data (
    p_sql_statement      in varchar2,
    p_min_columns        in number,
    p_max_columns        in number,
    p_component_name     in varchar2,
    p_search_type        in varchar2,
    p_search_column_no   in varchar2,
    p_search_string      in varchar2,
    p_first_row          in number      default null,
    p_max_rows           in number      default null,
    p_auto_bind_items    in boolean     default true,
    p_bind_list          in t_bind_list default c_empty_bind_list,
    p_support_legacy_lov in boolean     default false )
    return t_column_value_list;
```

**Parameters**

- `p_sql_statement`: SQL statement used for the lookup.
- `p_min_columns`: Minimum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_max_columns`: Minimum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_component_name`: The name of the page item or report column, ... which is used in case an error has to be displayed.
- `p_search_type`: Use one of the `c_search_*` constants.
- `p_search_column_no`: Number of the column used to restrict the SQL statement. Must be within the `p_min_columns` through `p_max_columns` range.
- `p_search_string`: Value which should be used to restrict the query.
- `p_first_row`: Skips all rows before the specified row. Can be used for pagination.
- `p_max_rows`: Maximum number of return rows allowed.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.
- `p_support_legacy_lov`: For internal use only.

**Returns:** `t_column_value_list` - Table of `APEX_APPLICATION_GLOBAL.VC_ARR2` indexed by column number.

### `get_data (function)`

```plsql
function get_data (
    p_sql_handler        in t_sql_handler,
    p_search_column_name in varchar2      default null,
    p_search_string      in varchar2      default null )
    return t_column_value_list;
```

Executes the query restricted by search string (optional) and returns the values for each column. Note: All column values are returned as a string, independent of their original data type! p_sql_handler: Record returned by get_sql_handler. p_search_column_name: Column name which…

### `get_data (function)`

```plsql
function get_data (
    p_sql_handler      in t_sql_handler,
    p_search_column_no in binary_integer,
    p_search_string    in varchar2 )
    return t_column_value_list;
```

Same as the above get_data but references the search column by position number.

### `get_data2 (function)`

```plsql
function get_data2 (
    p_sql_statement      in varchar2,
    p_min_columns        in number,
    p_max_columns        in number,
    p_data_type_list     in wwv_flow_global.vc_arr2 default c_empty_data_type_list,
    p_component_name     in varchar2,
    p_search_type        in varchar2    default null,
    p_search_column_name in varchar2    default null,
    p_search_string      in varchar2    default null,
    p_first_row          in number      default null,
    p_max_rows           in number      default null,
    p_auto_bind_items    in boolean     default true,
    p_bind_list          in t_bind_list default c_empty_bind_list )
    return t_column_list;
```

**Parameters**

- `p_sql_statement`: SQL statement used for the lookup.
- `p_min_columns`: Minimum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_max_columns`: Minimum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_data_type_list`: If provided, checks to make sure the data type for each column matches the specified data type in the array. Use the constants `c_data_type_*` for available data types.
- `p_component_name`: The name of the page item or report column, ... which is used in case an error has to be displayed.
- `p_search_type`: Use one of the c_search_* constants. .
- `p_search_column_name`: Column name which should be used to restrict the SQL statement.
- `p_search_string`: Value which should be used to restrict the query.
- `p_first_row`: Skips all rows before the specified row. Can be used for pagination.
- `p_max_rows`: Maximum number of return rows allowed.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.

**Returns:** `t_column_list` - Table of `t_column` indexed by pls_integer.

### `get_data2 (function)`

```plsql
function get_data2 (
    p_sql_statement    in varchar2,
    p_min_columns      in number,
    p_max_columns      in number,
    p_data_type_list   in wwv_flow_global.vc_arr2 default c_empty_data_type_list,
    p_component_name   in varchar2,
    p_search_type      in varchar2,
    p_search_column_no in varchar2,
    p_search_string    in varchar2,
    p_first_row        in number      default null,
    p_max_rows         in number      default null,
    p_auto_bind_items  in boolean     default true,
    p_bind_list        in t_bind_list default c_empty_bind_list )
    return t_column_list;
```

**Parameters**

- `p_sql_statement`: SQL statement used for the lookup.
- `p_min_columns`: Minimum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_max_columns`: Minimum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_data_type_list`: If provided, checks to make sure the data type for each column matches the specified data type in the array. Use the constants `c_data_type_*` for available data types.
- `p_component_name`: The name of the page item or report column, ... which is used in case an error has to be displayed.
- `p_search_type`: Use one of the c_search_* constants.
- `p_search_column_no`: Number of the column used to restrict the SQL statement. Must be within the `p_min_columns` through `p_max_columns` range.
- `p_search_string`: Value which should be used to restrict the query.
- `p_first_row`: Skips all rows before the specified row. Can be used for pagination.
- `p_max_rows`: Maximum number of return rows allowed.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.

**Returns:** `t_column_list` - Table of `t_column` indexed by pls_integer.

### `get_data2 (function)`

```plsql
function get_data2 (
    p_sql_statement      in varchar2,
    p_region             in wwv_flow_plugin_api.t_region,
    p_search_type        in varchar2    default null,
    p_search_column_name in varchar2    default null,
    p_search_string      in varchar2    default null,
    p_first_row          in number      default null,
    p_max_rows           in number      default null,
    p_auto_bind_items    in boolean     default true,
    p_bind_list          in t_bind_list default c_empty_bind_list )
    return t_column_list;
```

Executes the query restricted by search string (optional) and returns the values for each column. This function expects a t_region record to automatically set the format_mask in the t_column_value record which will be sued by set_component_values.…

### `get_data2 (function)`

```plsql
function get_data2 (
    p_sql_handler        in t_sql_handler,
    p_search_column_name in varchar2       default null,
    p_search_string      in varchar2       default null )
    return t_column_list;
```

Executes the query restricted by search string (optional) and returns the values for each column. p_sql_handler: Record returned by get_sql_handler. p_search_column_name: Column name which should be used to restrict the SQL statement. p_search_string: The… Note: prepare_query has to be called before!

### `get_data2 (function)`

```plsql
function get_data2 (
    p_sql_handler      in t_sql_handler,
    p_search_column_no in binary_integer,
    p_search_string    in varchar2 )
    return t_column_list;
```

Same as the above get_data2 but references the search column by position number.

### `get_data2 (procedure)`

```plsql
procedure get_data2 (
    p_sql_handler in            t_sql_handler,
    p_array_size  in            pls_integer,
    p_column_list in out nocopy t_column_list );
```

Fetches rows until p_array_size is reached and returns the values for each column. p_sql_handler: Record returned by get_sql_handler. p_array_size: Number of rows which should be fetched, set to NULL if all rows should be fetched. p_column_list: Array… Note: init_get_data2 has to be called before!

### `get_data_type (function)`

```plsql
function get_data_type (
    p_col_type      in number,
    p_col_type_name in varchar2 default null )
    return varchar2;
```

Maps the numeric column type in p_sql_handler.column_list(x).col_type into fewer data types defined by the constants c_data_type_*.
