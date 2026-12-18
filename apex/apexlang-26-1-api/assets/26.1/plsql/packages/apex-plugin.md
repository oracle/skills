# APEX_PLUGIN

Source: `core/wwv_flow_plugin_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_PLUGIN_API`.

The `APEX_PLUGIN` package provides the interface declarations and some utility functions to work with plug-ins.

Full package contracts: [APEX_PLUGIN](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_PLUGIN.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `get_ajax_identifier (function)`

```plsql
function get_ajax_identifier return varchar2;
```

This function returns the Ajax identifier used to call the Ajax callback function defined for the plug-in. Note: This function only works in the context of a plug-in rendering function call and only if the plug-in has defined an Ajax function callback in the plug-in definition.

**Example**

```plsql
procedure render_set_value (
p_dynamic_action in            apex_plugin.t_dynamic_action )
p_result         in out nocopy apex_plugin.t_dynamic_action_render_result
is
begin
p_result.function_name    := 'com_oracle_apex_set_value';
p_result.ajax_identifier  := apex_plugin.get_ajax_identifier;
end;
```

### `get_input_name_for_item (function)`

```plsql
function get_input_name_for_item return t_input_name;
```

Public functions deprecation note of `get_input_name_for_page_item`. Returns the name attribute which has to be used for a HTML input element if you want that the value of the element is stored in session state when the page is submitted.

### `get_input_name_for_page_item (function), deprecated`

```plsql
function get_input_name_for_page_item (
    p_is_multi_value in boolean )
    return varchar2;
```

** DEPRECATED APIs Note: This function is only useful when called in the rendering function of an item type plug-in. Use this function when you want to render an HTML input element in the rendering…

**Parameters**

- `p_is_multi_value`: If the HTML input element has multiple values, such as a select list with `multiple="multiple"`, then set `p_is_multi_value` to `TRUE`.

**Returns:** The mapping name for your page item.

**Deprecated:** ! Use `APEX_PLUGIN.GET_INPUT_NAME_FOR_ITEM` instead! ! This function has to be called before you write something to the HTTP buffer with HTP.P(RN).
