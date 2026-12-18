# APEX_PLUGIN_UTIL routines, part 2

[API index](./apex-plugin-util.md) · Source `core/wwv_flow_plugin_util.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_PLUGIN_UTIL](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_PLUGIN_UTIL.html).

### `get_data_type_as_string (function)`

```plsql
function get_data_type_as_string (
    p_column in wwv_flow_exec_api.t_column )
    return varchar2;
```

Maps the numeric column data type into a string.

### `get_data_type_as_string (function)`

```plsql
function get_data_type_as_string (
    p_data_type in wwv_flow_exec_api.t_data_type )
    return varchar2;
```

Maps the numeric column data type into a string.

### `get_data_type_from_string (function)`

```plsql
function get_data_type_from_string (
    p_data_type in varchar2 ) return wwv_flow_exec_api.t_data_type;
```

Maps the string data type into a numeric value.

### `get_display_data (function)`

```plsql
function get_display_data (
    p_sql_statement        in varchar2,
    p_min_columns          in number,
    p_max_columns          in number,
    p_component_name       in varchar2,
    p_display_column_no    in binary_integer default 1,
    p_search_column_no     in binary_integer default 2,
    p_search_string        in varchar2,
    p_display_extra        in boolean        default true,
    p_escape_display_extra in boolean        default true,
    p_auto_bind_items      in boolean        default true,
    p_bind_list            in t_bind_list    default c_empty_bind_list,
    p_support_legacy_lov   in boolean        default false )
    return varchar2;
```

**Parameters**

- `p_sql_statement`: SQL statement used for the lookup.
- `p_min_columns`: Minimum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_max_columns`: Minimum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_component_name`: The name of the page item or report column, ... which is used in case an error has to be displayed.
- `p_display_column_no`: Number of the column which should be returned from the SQL statement. Has to be in range of `p_min_column` and `p_max_column`.
- `p_search_column_no`: Column which should be used to restrict the SQL statement. Has to be in range of `p_min_column` and `p_max_column`.
- `p_search_string`: Value which should be looked up.
- `p_display_extra`: If set to `TRUE` and a value isn't found, the search value will be added to the result instead.
- `p_escape_display_extra`: If set to `TRUE`, `p_search_string` will be escaped if added as "Display Extra" value.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.
- `p_support_legacy_lov`: For internal use only.

**Returns:** The value of the first record of the column specified by `p_display_column_no`. If no record was found, it contains the value of `p_search_string` if the parameter `p_display_extra` is set to `TRUE`. Otherwise, NULL is returned.

### `get_display_data (function)`

```plsql
function get_display_data (
    p_sql_statement        in varchar2,
    p_min_columns          in number,
    p_max_columns          in number,
    p_component_name       in varchar2,
    p_display_column_no    in binary_integer default 1,
    p_search_column_no     in binary_integer default 2,
    p_search_value_list    in wwv_flow_global.vc_arr2,
    p_display_extra        in boolean        default true,
    p_escape_display_extra in boolean        default true,
    p_auto_bind_items      in boolean        default true,
    p_bind_list            in t_bind_list    default c_empty_bind_list,
    p_support_legacy_lov   in boolean        default false )
    return wwv_flow_global.vc_arr2;
```

**Parameters**

- `p_sql_statement`: SQL statement used for the lookup.
- `p_min_columns`: Minimum number of return columns.
- `p_max_columns`: Maximum number of return columns. Used to check if the SQL statement complies to the number of required columns.
- `p_component_name`: In case an error is returned, this is the name of the page item or report column used to display the error message.
- `p_display_column_no`: Number of the column returned from the SQL statement. Must be within the `p_min_columns` through `p_max_columns` range.
- `p_search_column_no`: Number of the column used to restrict the SQL statement. Must be within the `p_min_columns` through `p_max_columns` range.
- `p_search_value_list`: Array of values to look up.
- `p_display_extra`: If set to `TRUE` and a value is not found, the search value will be added to the result instead.
- `p_escape_display_extra`: If set to `TRUE`, `p_search_string` will be escaped if added as "Display Extra" value.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.
- `p_support_legacy_lov`: For internal use only.

**Returns:** `apex_application_global.vc_arr2`: List of VARCHAR2 indexed by PLS_INTEGER. For each entry in `p_search_value_list`, the resulting array contains the value of the first record of the column specified by `p_display_column_no` in the same…

### `get_display_data (function)`

```plsql
function get_display_data (
    p_sql_handler          in t_sql_handler,
    p_display_column_no    in binary_integer default 1,
    p_search_column_no     in binary_integer default 2,
    p_search_value_list    in wwv_flow_global.vc_arr2,
    p_display_extra        in boolean        default true,
    p_escape_display_extra in boolean        default true,
    p_auto_bind_items      in boolean        default true,
    p_bind_list            in t_bind_list    default c_empty_bind_list )
    return wwv_flow_global.vc_arr2;
```

Gets the display (lookup) values for the values specified in p_search_value_list. p_sql_handler: Record returned by get_sql_handler. p_display_column_no: Column which should be returned from the SQL statement. Has to be in range of p_min_column and… Note: get_sql_handler has to be called before! prepare_query will be…

### `get_element_attributes (function)`

```plsql
function get_element_attributes (
    p_item                  in wwv_flow_plugin_api.t_item,
    p_name                  in varchar2 default null,
    p_default_class         in varchar2 default null,
    p_add_id                in boolean  default true,
    p_add_required          in boolean  default true,
    p_add_labelledby        in boolean  default true,
    p_aria_describedby_id   in varchar2 default null,
    p_add_multi_value       in boolean  default false )
    return varchar2;
```

This function returns some of the general attributes of an HTML element (eg. `id`, `name`, `required`, `placeholder`, `aria-error-attributes`, `class`) which should be used if a HTML input/select/textarea/... tag is generated to get a consistent set of…

**Parameters**

- `p_item`: The `p_item` parameter of your plug-in function.
- `p_name`: The value returned by `APEX_PLUGIN.GET_INPUT_NAME_FOR_PAGE_ITEM`.
- `p_default_class`: Default CSS class contained in the result string.
- `p_add_id`: If `TRUE`, then the `id` attribute is also contained in the result string.
- `p_add_required`: Set to `TRUE` to include the required HTML attribute. Internally, it will check if `p_item` is marked as required or not.
- `p_add_labelledby`: Set to `FALSE` to render a HTML input element like input/select/ textarea which doesn't require specifying the `aria-labelledby` attribute because the label's `for` attribute will work for those HTML input elements.…
- `p_aria_describedby_id`: Pass additional IDs here that you would like `get_element_attributes` to include in the value it renders for the `aria-describedby` attribute on the form element. This is used to convey additional information to users…
- `p_add_multi_value`: If `TRUE`, renders the required attributes for multiple values (multi-value, multi-value-storage, multi-value-separator). Used for items that support the multiple value infrastructure.

### `get_exec_context (function)`

```plsql
function get_exec_context(
    p_column_list    in t_column_list,
    p_max_rows       in number      default null ) return wwv_flow_exec.t_context;
```

Converts a t_column_list structure to a wwv_flow_exec context object, which can be further processed by wwv_flow_exec procedures

### `get_html_attr (function)`

```plsql
function get_html_attr (
    p_name  in varchar2,
    p_value in varchar2 )
    return varchar2;
```

This function returns a properly escaped HTML attribute if `p_value` is not `NULL`.

**Parameters**

- `p_name`: The HTML attribute in lower case.
- `p_value`: The text string that is escaped.

### `get_link (function)`

```plsql
function get_link (
    p_url                in varchar2,
    p_text               in varchar2,
    p_escape_text        in boolean  default true,
    p_attributes         in varchar2 default null,
    p_triggering_element in varchar2 default null )
    return varchar2;
```

Returns an <a href>xxx</a> HTML tag where p_url is automatically converted to a valid APEX url (checksum, dialog, ...).

### `get_orderby_nulls_support (function)`

```plsql
function get_orderby_nulls_support
    return wwv_flow_exec_api.t_supports_orderby_nulls_as;
```

This function checks whether the current data source is enabled to specify a `NULLS` clause for sorting. While this is always the case for local and REST-enabled SQL, some REST APIs might not support it. Plug-In developers can use this function to determine…

**Returns:** An instance of `APEX_EXEC.T_SUPPORTS_ORDERBY_NULLS_AS` which indicates whether `ORDER BY NULLS` clauses are supported, or how the REST API treats `NULLS` when ordering. `APEX_EXEC.C_ORDERBY_NULLS_FLEXIBLE`: The data source supports `ORDER…

### `get_plsql_expression_result (function)`

```plsql
function get_plsql_expression_result (
    p_plsql_expression in varchar2,
    p_auto_bind_items  in boolean     default true,
    p_bind_list        in t_bind_list default c_empty_bind_list )
    return varchar2;
```

This function executes a PL/SQL expression and returns a result. This function also performs the binding of any bind variables in the provided PL/SQL expression. This function is usually used for plug-in attributes of type PL/SQL expression.

**Parameters**

- `p_plsql_expression`: A PL/SQL expression that returns a string.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.

**Returns:** String result value returned by the PL/SQL Expression.

### `get_plsql_expr_result_boolean (function)`

```plsql
function get_plsql_expr_result_boolean (
    p_plsql_expression in varchar2,
    p_auto_bind_items  in boolean     default true,
    p_bind_list        in t_bind_list default c_empty_bind_list )
    return boolean;
```

This function executes a PL/SQL expression and returns a Boolean result. This function also performs the binding of any bind variables in the provided PL/SQL expression. This function is usually used for plug-in attributes of type PL/SQL expression.

**Parameters**

- `p_plsql_expression`: A PL/SQL expression that returns a Boolean.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items). .
- `p_bind_list`: Additional bind variables to be used for the SQL query. .

**Returns:** Boolean result value returned by the PL/SQL function block.

### `get_plsql_expr_result_clob (function)`

```plsql
function get_plsql_expr_result_clob (
    p_plsql_expression in varchar2,
    p_auto_bind_items  in boolean     default true,
    p_bind_list        in t_bind_list default c_empty_bind_list )
    return clob;
```

This function executes a PL/SQL expression and returns a CLOB result. This function also performs the binding of any bind variables in the provided PL/SQL expression. This function is usually used for plug-in attributes of type PL/SQL expression.

**Parameters**

- `p_plsql_expression`: A PL/SQL expression that returns a CLOB.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.

**Returns:** CLOB result value returned by the PL/SQL function block.

### `get_plsql_function_result (function)`

```plsql
function get_plsql_function_result (
    p_plsql_function  in varchar2,
    p_auto_bind_items in boolean     default true,
    p_bind_list       in t_bind_list default c_empty_bind_list )
    return varchar2;
```

This function executes a PL/SQL function block and returns the result. This function also performs binding of bind variables in the provided PL/SQL function body. This function is usually used for plug-in attributes of type PL/SQL function body.

**Parameters**

- `p_plsql_function`: A PL/SQL function block that returns a result of type string.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.

**Returns:** String result value returned by the PL/SQL function block.

### `get_plsql_func_result_boolean (function)`

```plsql
function get_plsql_func_result_boolean (
    p_plsql_function  in varchar2,
    p_auto_bind_items in boolean     default true,
    p_bind_list       in t_bind_list default c_empty_bind_list )
    return boolean;
```

This function executes a PL/SQL function block and returns the result. This function also performs binding of bind variables in the provided PL/SQL function body. This function is usually used for plug-in attributes of type PL/SQL function body.

**Parameters**

- `p_plsql_function`: A PL/SQL function block that returns a Boolean.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.

**Returns:** Boolean result value returned by the PL/SQL function block.

### `get_plsql_func_result_clob (function)`

```plsql
function get_plsql_func_result_clob (
    p_plsql_function  in varchar2,
    p_auto_bind_items in boolean     default true,
    p_bind_list       in t_bind_list default c_empty_bind_list )
    return clob;
```

This function executes a PL/SQL function block and returns the CLOB result. This function also performs binding of bind variables in the provided PL/SQL function body. This function is usually used for plug-in attributes of type PL/SQL function body.

**Parameters**

- `p_plsql_function`: A PL/SQL function block that returns a result of type CLOB.
- `p_auto_bind_items`: Whether to auto-bind APEX items (page and application items).
- `p_bind_list`: Additional bind variables to be used for the SQL query.

**Returns:** CLOB result value returned by the PL/SQL function block.

### `get_position_in_list (function), deprecated`

```plsql
function get_position_in_list (
    p_list  in wwv_flow_global.vc_arr2,
    p_value in varchar2 )
    return number;
```

24.2 This function returns the position in the list where `p_value` is stored. If it is not found, `NULL` is returned.

**Parameters**

- `p_list`: Array of type `apex_application_global.vc_arr2` that contains entries of type VARCHAR2.
- `p_value`: Value located in the `p_list` array.

**Returns:** Returns the position of `p_value` in the array `p_list`. If it is not found, `NULL` is returned.

### `get_rows (function)`

```plsql
function get_rows(
    p_context        in out nocopy wwv_flow_exec.t_context,
    p_column_list    in out nocopy t_column_list,
    p_amount         in            pls_integer             default 1,
    p_column_order   in            wwv_flow_global.vc_arr2 default wwv_flow_global.c_empty_vc_arr2 ) return boolean;
```

Fetches the rows from a wwv_flow_exec context to the t_column_list structure.

### `get_search_string (function)`

```plsql
function get_search_string (
    p_search_type   in varchar2,
    p_search_string in varchar2 )
    return varchar2;
```

Based on the provided value in `p_search_type`, the passed in value of `p_search_string` is returned unchanged or is converted to uppercase. Use this function with the `p_search_string` parameter of `GET_DATA` and `GET_DATA2`.

**Parameters**

- `p_search_type`: Use one of the c_search_* constants.
- `p_search_string`: Search string.

**Returns:** Returns `p_search_string` unchanged, or in uppercase if `p_search_type` is of type `c_search_contains_ignore` or `c_search_exact_ignore`.

### `get_sql_handler (function)`

```plsql
function get_sql_handler (
    p_sql_statement   in varchar2,
    p_min_columns     in number,
    p_max_columns     in number,
    p_data_type_list  in wwv_flow_global.vc_arr2 default c_empty_data_type_list,
    p_component_name  in varchar2,
    p_auto_bind_items in boolean     default true,
    p_bind_list       in t_bind_list default c_empty_bind_list )
    return t_sql_handler;
```

Opens a sql cursor and returns useful information about the SQL statement in a record structure. Like used bind variables, column information, ... p_sql_statement: SQL statement which should be executed. p_min_columns and p_max_columns: Used to check if the… Note: This parameter should be used in combination with…

### `get_value_as_varchar2 (function)`

```plsql
function get_value_as_varchar2 (
    p_data_type   in varchar2,
    p_value       in t_value,
    p_format_mask in varchar2 default null )
    return varchar2;
```

This function can be used if you use `APEX_PLUGIN_UTIL.GET_DATA2` to read the column values along with their original data types. It will convert and return the passed in `p_value` as `VARCHAR2`.

**Parameters**

- `p_data_type`: The data type of the value stored in `p_value`.
- `p_value`: The value of type `t_value` which contains the value to be converted and returned as `VARCHAR2`.
- `p_format_mask`: The format mask used to convert the value into a `VARCHAR2`.

### `get_web_source_operation (function)`

```plsql
function get_web_source_operation(
    p_web_source       in wwv_flow_plugin_api.t_web_source,
    p_db_operation     in wwv_flow_plugin_api.t_db_operation   default null,
    p_perform_init     in boolean                              default false,
    p_preserve_headers in boolean                              default false )
    return wwv_flow_plugin_api.t_web_source_operation;
```

This function gets a REST Data Source operation operation. The REST Data Source operation object contains all meta data for the HTTP request which needs to be done to implement the given database operation (such as INSERT, UPDATE, DELETE).

**Parameters**

- `p_web_source`: REST Data Source plug-in meta data.
- `p_db_operation`: Database operation for which to look up the REST Data Source operation (UPDATE -> PUT, INSERT -> POST) etc.
- `p_db_operation`: Whether to initialize the HTTP request environment (HTTP request headers, cookies, request body placeholder replacements) or not. If passed as false, the Plug-In developer is responsible for setting up the environment…
- `p_perform_init`: Whether to initialize the HTTP request environment (HTTP request headers, - cookies, request body placeholder replacements). If passed as false, the Plug-In developer is responsible for setting up the environment…
- `p_preserve_headers`: Whether to preserve HTTP request headers in `APEX_WEB_SERVICE.G_REQUEST_HEADERS`.

**Returns:** Plug-In meta data for the web source operation.

### `init_get_data2 (function)`

```plsql
function init_get_data2 (
    p_sql_handler        in t_sql_handler,
    p_search_column_name in varchar2       default null,
    p_search_string      in varchar2       default null )
    return t_column_list;
```

Initializes the array fetching with get_data2 where p_column_list is specified. It executes the query restricted by search string (optional) and returns the meta data for each column. You have to call get_data2 with the p_column_list parameter to read the… Note: prepare_query has to be called before!

### `is_component_used (function)`

```plsql
function is_component_used (
    p_build_option_id         in number   default null,
    p_authorization_scheme_id in varchar2,
    p_condition_type          in varchar2,
    p_condition_expression1   in varchar2,
    p_condition_expression2   in varchar2,
    p_component               in varchar2 default null )
    return boolean;
```

This function returns `TRUE` if the passed build option, authorization and condition are valid to display, process, or use this component.

**Parameters**

- `p_build_option_id`
- `p_authorization_scheme_id`
- `p_condition_type`
- `p_condition_expression1`
- `p_condition_expression2`
- `p_component`

### `is_equal (function)`

```plsql
function is_equal (
    p_value1 in varchar2,
    p_value2 in varchar2 )
    return boolean;
```

This function returns `TRUE` if both values are equal and `FALSE` if not. If both values are `NULL`, `TRUE` is returned.

**Parameters**

- `p_value1`: First value to compare.
- `p_value2`: Second value to compare.

### `item_names_to_dom (function)`

```plsql
function item_names_to_dom (
    p_item_names     in varchar2,
    p_dynamic_action in wwv_flow_plugin_api.t_dynamic_action )
    return varchar2;
```

Returns a comma delimited string of DOM ids based on a comma delimited string of page- and region column names.

### `item_names_to_dom (function)`

```plsql
function item_names_to_dom (
    p_item_names in varchar2,
    p_item       in wwv_flow_plugin_api.t_item )
    return varchar2;
```

Returns a comma delimited string of DOM ids based on a comma delimited string of page- and region column names.

### `item_names_to_jquery (function)`

```plsql
function item_names_to_jquery (
    p_item_names     in varchar2,
    p_dynamic_action in wwv_flow_plugin_api.t_dynamic_action )
    return varchar2;
```

Returns a jQuery selector based on a comma delimited string of page- and region column names.

### `item_names_to_jquery (function)`

```plsql
function item_names_to_jquery (
    p_item_names in varchar2,
    p_item       in wwv_flow_plugin_api.t_item )
    return varchar2;
```

Returns a jQuery selector based on a comma delimited string of page- and region column names.

### `make_rest_request (procedure)`

```plsql
procedure make_rest_request(
    p_web_source_operation in            wwv_flow_plugin_api.t_web_source_operation,
    p_request_body         in            clob    default null,
    p_bypass_cache         in            boolean default false,
    p_time_budget          in out nocopy number,
    p_response             in out nocopy clob,
    p_response_parameters  in out nocopy wwv_flow_plugin_api.t_web_source_parameters );
```

**Parameters**

- `p_web_source_operation`: Plug-In meta data for the Web Source operation.
- `p_request_body`: Override request body to use.
- `p_bypass_cache`: If `TRUE`, the cache will not be used.
- `p_time_budget`: If `all rows` are to be fetched (multiple HTTP requests), then the process will stopped when the time budget is exhausted. An error will be raised.
- `p_response`
- `p_response_parameters`

**Returns:** p_time_budget: Time budget left after request has been made. p_response: Received response of the HTTP invocation. p_response_parameters: Received response headers and cookies, based on web source meta data.

### `make_rest_request (procedure)`

```plsql
procedure make_rest_request(
    p_web_source_operation in            wwv_flow_plugin_api.t_web_source_operation,
    p_request_body         in            clob default null,
    p_response             in out nocopy clob,
    p_response_parameters  in out nocopy wwv_flow_plugin_api.t_web_source_parameters );
```

**Parameters**

- `p_web_source_operation`: Plug-In meta data for the Web Source operation.
- `p_request_body`: Override request body to use.
- `p_response`
- `p_response_parameters`

**Returns:** p_response: Received response of the HTTP invocation. p_response_parameters: Received response headers and cookies, REST Data Source meta data.
