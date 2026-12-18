# APEX_PLUGIN_UTIL routines, part 3

[API index](./apex-plugin-util.md) · Source `core/wwv_flow_plugin_util.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_PLUGIN_UTIL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_PLUGIN_UTIL.html).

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

### `make_unsafe_html_element (function)`

```plsql
function make_unsafe_html_element (
    p_html in clob )
    return clob;
```

Escapes, and wraps the content in an a-unsafe-html element The caller must ensure the needed javascript dependencies are loaded as well

**Parameters**

- `p_html`: The unescaped raw HTML string

**Returns:** the escaped HTML, wrapped in an a-unsafe-html tag

### `page_item_names_to_jquery (function), deprecated`

```plsql
function page_item_names_to_jquery (
    p_page_item_names in varchar2 )
    return varchar2;
```

24.2 This function returns a jQuery selector based on a comma delimited string of page item names. For example, you could use this function for a plug-in attribute called "Page Items to Submit"…

**Parameters**

- `p_page_item_names`: Comma-delimited list of page item names.

**Returns:** Transforms the page items specified in `p_page_item_names` into a jQuery selector.

### `parse_refetch_response (function)`

```plsql
function parse_refetch_response(
    p_web_source_operation in wwv_flow_plugin_api.t_web_source_operation,
    p_web_source           in wwv_flow_plugin_api.t_web_source,
    p_values_context       in wwv_flow_exec_api.t_context,
    p_response             in clob )
    return wwv_flow_exec_api.t_context;
```

This function parses the response from a "DML row refetch". A "row refetch" is used for lost update detection in order to verify that nobody else changed the row. To use this function, the REST Data Source must have a "Fetch Single Row" database operation… Note: This procedure always parses JSON at the root level, an…

**Parameters**

- `p_web_source_operation`: REST Data Source operation (Plug-In) meta data.
- `p_web_source`: REST Data Source (Plug-In) meta data.
- `p_response`: REST response to parse.
- `p_values_context`: Values context, needed for DML column definitions.

**Returns:** `APEX_EXEC` "Values" context object for the plug-in developer to retrieve the checksum or column values.

### `prepare_query (procedure)`

```plsql
procedure prepare_query (
    p_sql_handler        in out nocopy t_sql_handler,
    p_search_type        in varchar2,
    p_search_column_name in varchar2,
    p_first_row          in number         default null,
    p_max_rows           in number         default null,
    p_auto_bind_items    in boolean        default true,
    p_bind_list          in t_bind_list    default c_empty_bind_list );
```

Creates and parses a SQL statement based on p_search_type and p_max_row. The procedure also already binds all page item bind variables. Call get_data afterwards to get the actual data. p_sql_handler: Record returned by get_sql_handler. p_search_type: Use one… Note: get_sql_handler has to be called before this call.

### `prepare_query (procedure)`

```plsql
procedure prepare_query (
    p_sql_handler      in out nocopy t_sql_handler,
    p_search_type      in varchar2       default null,
    p_search_column_no in binary_integer default 2,
    p_first_row        in number         default null,
    p_max_rows         in number         default null,
    p_auto_bind_items  in boolean        default true,
    p_bind_list        in t_bind_list    default c_empty_bind_list );
```

Creates and parses a SQL statement based on p_search_type and p_max_row. The procedure also already binds all page item bind variables. Call get_data afterwards to get the actual data. p_sql_handler: Record returned by get_sql_handler. p_search_type: Use one… Note: get_sql_handler has to be called before this call.

### `print_display_only (procedure), deprecated`

```plsql
procedure print_display_only (
    p_item             in wwv_flow_plugin_api.t_item,
    p_display_value    in wwv_flow_session_state_api.t_value,
    p_show_line_breaks in boolean,
    p_escape           in boolean  default null,
    p_id_postfix       in varchar2 default '_DISPLAY',
    p_show_icon        in boolean  default true );
```

Please use `APEX_PLUGIN_UTIL.PRINT_READ_ONLY` instead.

**Parameters**

- `p_item`: The `p_item` record to be passed in.
- `p_display_value`: Text to be displayed. `P_PARAM.SESSION_STATE_VALUE` should be passed in.
- `p_show_line_breaks`: If set to `TRUE`, line breaks in `p_display_value` are changed to `<br />`, so that the browser renders them as line breaks.
- `p_escape`: Whether to escape the value. If `p_escape` is unspecified, the value from `p_item` is used.
- `p_id_postfix`: Postfix which is getting added to the value in `p_item.name` to get the ID for the `SPAN` tag. Default is `_DISPLAY`.
- `p_show_icon`: Whether to render the item icon. Default is `TRUE`.

### `print_display_only (procedure), deprecated`

```plsql
procedure print_display_only (
    p_item_name        in varchar2,
    p_display_value    in varchar2,
    p_show_line_breaks in boolean,
    p_escape           in boolean,
    p_attributes       in varchar2,
    p_id_postfix       in varchar2 default '_DISPLAY' );
```

Please use `APEX_PLUGIN_UTIL.PRINT_READ_ONLY` instead.

**Parameters**

- `p_item_name`: Name of the page item. This parameter should be called with `p_item.name`.
- `p_display_value`: Text to be displayed.
- `p_show_line_breaks`: If set to `TRUE`, line breaks in `p_display_value` are changed to `<br />`, so that the browser renders them as line breaks.
- `p_escape`: Whether to escape the value.
- `p_attributes`: Additional attributes added to the `SPAN` tag.
- `p_id_postfix`: Postfix which is getting added to the value in `p_item_name` to get the ID for the `SPAN` tag. Default is `_DISPLAY`.

### `print_escaped_value (procedure)`

```plsql
procedure print_escaped_value (
    p_value in varchar2 );
```

**Parameters**

- `p_value`: Text which should be escaped and then printed to the HTTP buffer.

### `print_escaped_value (procedure)`

```plsql
procedure print_escaped_value (
    p_value in wwv_flow_session_state_api.t_value );
```

**Parameters**

- `p_value`: Text which should be escaped and then printed to the HTTP buffer.

### `print_escaped_value (procedure)`

```plsql
procedure print_escaped_value (
    p_param in wwv_flow_plugin_api.t_item_render_param );
```

### `print_hidden (procedure)`

```plsql
procedure print_hidden (
    p_item_name  in varchar2,
    p_value      in varchar2,
    p_id_postfix in varchar2 default null );
```

### `print_hidden (procedure)`

```plsql
procedure print_hidden (
    p_item       in wwv_flow_plugin_api.t_item,
    p_param      in wwv_flow_plugin_api.t_item_render_param,
    p_id_postfix in varchar2 default null,
    p_classes    in varchar2 default null );
```

**Parameters**

- `p_item`: The `p_item` record to be passed in.
- `p_param`: The `p_param` record to be passed in.
- `p_id_postfix`: A postfix for the ID of the hidden element. It is appended to the item's name.
- `p_classes`: Additional classes for the hidden element.

### `print_hidden (procedure)`

```plsql
procedure print_hidden (
    p_item       in wwv_flow_plugin_api.t_item,
    p_value      in varchar2,
    p_id_postfix in varchar2 default null,
    p_classes    in varchar2 default null );
```

### `print_hidden (procedure)`

```plsql
procedure print_hidden (
    p_item_name  in varchar2,
    p_value      in wwv_flow_session_state_api.t_value,
    p_id_postfix in varchar2 default null,
    p_classes    in varchar2 default null );
```

### `print_hidden_if_readonly (procedure)`

```plsql
procedure print_hidden_if_readonly (
    p_item_name           in varchar2,
    p_value               in varchar2,
    p_is_readonly         in boolean,
    p_is_printer_friendly in boolean,
    p_id_postfix          in varchar2 default null );
```

**Parameters**

- `p_item_name`: Name of the page item. For this parameter, the `p_item.name` should be passed in.
- `p_value`: Current value of the page item. For this parameter, `p_value` should be passed in.
- `p_is_readonly`: If the item is rendered readonly. For this parameter, `p_is_readonly` should be passed in.
- `p_is_printer_friendly`: If the item is rendered in printer friendly mode. For this parameter, `p_is_printer_friendly` should be passed in.
- `p_id_postfix`: Used to generate the ID attribute of the hidden field. It is build based on `p_item_name` and the value in `p_id_postfix`.

### `print_hidden_if_readonly (procedure)`

```plsql
procedure print_hidden_if_readonly (
    p_item       in wwv_flow_plugin_api.t_item,
    p_param      in wwv_flow_plugin_api.t_item_render_param,
    p_id_postfix in varchar2 default null );
```

### `print_hidden_protected (procedure)`

```plsql
procedure print_hidden_protected (
    p_item_name  in varchar2,
    p_value      in varchar2,
    p_id_postfix in varchar2 default null );
```

### `print_hidden_protected (procedure)`

```plsql
procedure print_hidden_protected (
    p_item_name  in varchar2,
    p_value      in wwv_flow_session_state_api.t_value,
    p_id_postfix in varchar2 default null );
```

Outputs a hidden protected field to store the page item value.

### `print_item_icon (procedure)`

```plsql
procedure print_item_icon (
    p_item             in wwv_flow_plugin_api.t_item
);
```

Outputs a SPAN tag for the item icon

### `print_json_http_header (procedure)`

```plsql
procedure print_json_http_header;
```

This procedure outputs a standard HTTP header for a JSON output.

### `print_lov_as_json (procedure)`

```plsql
procedure print_lov_as_json (
    p_sql_statement         in varchar2,
    p_component_name        in varchar2,
    p_escape                in boolean,
    p_replace_substitutions in boolean default false,
    p_set_mime_type         in boolean default true,
    p_support_legacy_lov    in boolean default false );
```

This procedure outputs a JSON response based on the result of a two column LOV in the format: [{"d":"display","r":"return"},{"d":...,"r":...},...] Note: The HTTP header is initialized with MIME type "application/json" as well.

**Parameters**

- `p_sql_statement`: A SQL statement which returns two columns from the SELECT.
- `p_component_name`: The name of the page item or report column that is used in case an error is displayed.
- `p_escape`: If set to `TRUE`, the value of the display column will be escaped, otherwise it will be output as is.
- `p_replace_substitutions`: If set to TRUE, `APEX_PLUGIN_UTIL.REPLACE_SUBSTITUTIONS` will be called for the value of the display column, otherwise it will be output as is.
- `p_set_mime_type`: Internal. If set to TRUE, the HTTP header is initialized with mime type "application/json".
- `p_support_legacy_lov`: For internal use only.

### `print_option (procedure)`

```plsql
procedure print_option (
    p_display_value in varchar2,
    p_return_value  in varchar2,
    p_is_selected   in boolean,
    p_attributes    in varchar2,
    p_escape        in boolean  default true );
```

This procedure outputs an `OPTION` tag. The values are always escaped.

**Parameters**

- `p_display_value`: Text which is displayed by the option.
- `p_return_value`: Value which is set when the option is picked.
- `p_is_selected`: Set to `TRUE` if the selected attribute should be set for this option.
- `p_attributes`: Additional HTML attributes which should be set for the OPTION tag.
- `p_escape`: Set to `TRUE` if special characters in `p_display_value` should be escaped.

### `print_page_item_lov_as_json (procedure)`

```plsql
procedure print_page_item_lov_as_json (
    p_sql_statement         in varchar2,
    p_page_item_name        in varchar2,
    p_escape                in boolean,
    p_replace_substitutions in boolean default false,
    p_support_legacy_lov    in boolean default false /* for internal use only! */
    );
```

Outputs a JSON response based on the result of a two column LOV in the format: {"values":[{"d":"display","r":"return"},{"d":...,"r":...},...], "default":"..."} The difference to print_lov_as_json is that the result also contains the default value of the… Note: The HTTP header is initialized with mime type…

### `print_protected (procedure)`

```plsql
procedure print_protected (
    p_item_name in varchar2,
    p_value     in varchar2 );
```

### `print_protected (procedure)`

```plsql
procedure print_protected (
    p_param     in wwv_flow_plugin_api.t_item_render_param );
```

### `print_protected (procedure)`

```plsql
procedure print_protected (
    p_value     in wwv_flow_session_state_api.t_value );
```

### `print_read_only (procedure)`

```plsql
procedure print_read_only (
    p_item                  in wwv_flow_plugin_api.t_item,
    p_param                 in wwv_flow_plugin_api.t_item_render_param,
    p_value                 in wwv_flow_session_state_api.t_value  default wwv_flow_session_state_api.t_value(),
    p_display_value         in varchar2                            default c_ignore_display_value,
    p_width                 in pls_integer                         default null,
    p_height                in pls_integer                         default null,
    p_css_classes           in varchar2                            default null,
    p_protected             in boolean                             default true,
    p_escape                in boolean                             default true,
    p_show_icon             in boolean                             default true );
```

**Parameters**

- `p_item`: The item's `p_item` variable.
- `p_param`: The item's `p_param` variable.
- `p_value`: (Optional) The unescaped value (API always escapes it). If not passed, defaults to `p_param.session_state_value`.
- `p_display_value`: (Optional) Used as the display value. If not passed, defaults to `c_ignore_display_value` (and won't be used).
- `p_width`: (Optional) The width of the item. If not passed, uses `p_item.element_width`.
- `p_height`: (Optional) The height of the item. If not passed, uses `p_item.element_height`. If height is > 1, API renders textarea instead of text field.
- `p_css_classes`: (Optional) Additional CSS classes to be added to the text field, or textarea.
- `p_protected`: Add checksum for the value. Defaults to `TRUE`.
- `p_escape`: Controls escaping of `p_display_value` (`p_value` is always escaped). Defaults `TRUE`. p_show_icon Controls if the icon defined for the page item is rendered. Defaults `TRUE`.

### `print_read_only (procedure)`

```plsql
procedure print_read_only (
    p_item              in wwv_flow_plugin_api.t_item,
    p_param             in wwv_flow_plugin_api.t_item_render_param,
    p_value             in wwv_flow_session_state_api.t_value  default wwv_flow_session_state_api.t_value(),
    p_display_values    in wwv_flow_global.vc_arr2,
    p_width             in pls_integer                         default null,
    p_height            in pls_integer                         default null,
    p_css_classes       in varchar2                            default null,
    p_protected         in boolean                             default true,
    p_escape            in boolean                             default true,
    p_show_icon         in boolean                             default true );
```

**Parameters**

- `p_item`: The item's `p_item` variable.
- `p_param`: The item's `p_param` variable.
- `p_value`: (Optional) The unescaped value (API always escapes it). If not passed, defaults to `p_param.session_state_value`.
- `p_display_values`: Array of display values.
- `p_width`: (Optional) The width of the item. If not passed, uses `p_item.element_width`.
- `p_height`: (Optional) The height of the item. If not passed, uses `p_item.element_height`. If height is > 1, API renders textarea instead of text field.
- `p_css_classes`: (Optional) Additional CSS classes to be added to the text field, or textarea.
- `p_protected`: Add checksum for the value. Defaults to `TRUE`.
- `p_escape`: Controls escaping of `p_display_value` (`p_value` is always escaped). Defaults `TRUE`. p_show_icon Controls if the icon defined for the page item is rendered. Defaults `TRUE`.

### `print_unsafe_html (procedure)`

```plsql
procedure print_unsafe_html (
    p_html in clob );
```

Prints unsafe HTML content to be sanitized client-side Uses add_unsafe_html_javascript and make_unsafe_html_element

**Parameters**

- `p_html`: The unescaped raw HTML string

### `process_dml_response (procedure)`

```plsql
procedure process_dml_response(
    p_web_source_operation in wwv_flow_plugin_api.t_web_source_operation,
    p_web_source           in wwv_flow_plugin_api.t_web_source,
    p_response             in clob,
    p_status_code          in pls_integer,
    p_error_message        in varchar2,
    p_values_context       in wwv_flow_exec_api.t_context );
```

This procedure parses the DML request response and load return values to the values context object. Note: This procedure always parses JSON at the root level, an array column cannot be passed in. Array column contents can be accessed in the values context using `APEX_EXEC` procedures…

**Parameters**

- `p_web_source_operation`: REST Data Source operation (Plug-In) meta data..
- `p_web_source`: REST Data Source (Plug-In) meta data.
- `p_response`: REST response to parse.
- `p_status_code`: HTTP status code to use
- `p_error_message`: Error message to use.
- `p_values_context`: Values context to store the return values in.

### `register_refresh_handler (procedure)`

```plsql
procedure register_refresh_handler(
    p_region_dom_id    in varchar2,
    p_item_name        in varchar2 );
```

register a change handler for the item specified in the "Order By" expression within region source settings.

### `replace_substitutions (function)`

```plsql
function replace_substitutions (
    p_value  in varchar2,
    p_escape in boolean  default true )
    return varchar2;
```

Replaces all &ITEM. substitution references in p_value and returns the result. If p_escape is TRUE, special characters in the replaced values will be escaped.

### `set_component_values (procedure)`

```plsql
procedure set_component_values (
    p_column_value_list in t_column_list,
    p_row_num           in pls_integer );
```

This procedure extends Session State to include the column values of a specific row number. By doing so, columns can be referenced using substitution syntax or the `V` function in the same way as you can reference page or application items. Note: Always call `APEX_PLUGIN_UTIL.CLEAR_COMPONENT_VALUES` after you are…

**Parameters**

- `p_column_value_list`: Table of `t_column_list` returned by the call to `APEX_PLUGIN.GET_DATA2`.
- `p_row_num`: Row number in `p_column_value_list` for which the column values should be set in Session State.

### `split_multiple_value_to_table (function)`

```plsql
function split_multiple_value_to_table (
    p_value in clob,
    p_item  in wwv_flow_plugin_api.t_item )
    return wwv_flow_t_varchar2;
```

This function converts a separated input string into an array.

**Parameters**

- `p_value`: The input value.
- `p_item`: This type contains information about the current item.

**Returns:** An array of strings.

### `supports_data_source_access (function)`

```plsql
function supports_data_source_access(
    p_data_access_type in t_data_access_type,
    p_is_requested     in boolean )
    return boolean;
```

asserts that the current region source supports the requested data source access type.
