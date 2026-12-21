# APEX_JAVASCRIPT

Source: `core/wwv_flow_javascript_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_JAVASCRIPT_API`.

The `APEX_JAVASCRIPT` package provides utility functions for adding dynamic JavaScript code to HTTP output. This package is usually used for plug-in development.

Full package contracts: [APEX_JAVASCRIPT](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_JAVASCRIPT.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_3rd_party_library_file (procedure), deprecated`

```plsql
procedure add_3rd_party_library_file (
    p_library            in varchar2,
    p_file_name          in varchar2 default null,
    p_directory          in varchar2 default null,
    p_version            in varchar2 default null,
    p_requirejs_required in boolean  default false,
    p_jet_required       in boolean  default false,
    p_attributes         in varchar2 default null );
```

This procedure adds the script tag to load a 3rd party JavaScript library file (supported libraries: jQuery, jQueryUI) and will also take into account the specified Content Delivery Network for the…

**Parameters**

- `p_library`: Use one of the c_library_* constants.
- `p_file_name`: Has to be specified without version, `.min` and `.js`. If no file name is provided, the default library file will be loaded.
- `p_directory`: (Optional) Directory where the file `p_file_name` is located.
- `p_version`: (Optional) If no value is provided, then uses the same version shipped with APEX.
- `p_requirejs_required`: Has to be `TRUE`, if the library uses RequireJS in its code to load other JavaScript files.
- `p_jet_required`: Has to be true if the library uses Oracle JET.
- `p_attributes`: Extra attributes to add to the script tag. Note: Callers are responsible for escaping this parameter.

### `add_attribute (function)`

```plsql
function add_attribute (
    p_name      in varchar2,
    p_value     in varchar2,
    p_omit_null in boolean default true,
    p_add_comma in boolean default true )
    return varchar2;
```

**Parameters**

- `p_name`: Name of the JavaScript object attribute.
- `p_value`: Text to be assigned to the JavaScript object attribute.
- `p_omit_null`: If `p_omit_null` is `TRUE` and `p_value` is `NULL`, the function returns nothing. If `p_omit_null` is `FALSE` and `p_value` is `NULL`, the value null is returned for example: test:null).
- `p_add_comma`: If set to `TRUE`, a trailing comma is added when a value is returned.

### `add_attribute (function)`

```plsql
function add_attribute (
    p_name      in varchar2,
    p_value     in number,
    p_omit_null in boolean default true,
    p_add_comma in boolean default true )
    return varchar2;
```

**Parameters**

- `p_name`: Name of the JavaScript object attribute.
- `p_value`: Number which should be assigned to the JavaScript object attribute.
- `p_omit_null`: If `p_omit_null` is `TRUE` and `p_value` is `NULL`, the function returns nothing. If `p_omit_null` is `FALSE` and `p_value` is `NULL`, the value null is returned (for example: test:null).
- `p_add_comma`: If set to `TRUE`, a trailing comma is added when a value is returned.

### `add_attribute (function)`

```plsql
function add_attribute (
    p_name      in varchar2,
    p_value     in boolean,
    p_omit_null in boolean default true,
    p_add_comma in boolean default true )
    return varchar2;
```

**Parameters**

- `p_name`: Name of the JavaScript object attribute.
- `p_value`: Boolean which should be assigned to the JavaScript object attribute.
- `p_omit_null`: If `p_omit_null` is `TRUE` and `p_value` is `NULL`, the function returns nothing. If `p_omit_null` is `FALSE` and `p_value` is `NULL`, the value null is returned (for example: test:null).
- `p_add_comma`: If set to `TRUE`, a trailing comma is added when a value is returned.

### `add_attribute (function)`

```plsql
function add_attribute (
    p_name      in varchar2,
    p_value     in date,
    p_omit_null in boolean default true,
    p_add_comma in boolean default true )
    return varchar2;
```

**Parameters**

- `p_name`: Name of the JavaScript object attribute.
- `p_value`: Boolean which should be assigned to the JavaScript object attribute.
- `p_omit_null`: If `p_omit_null` is `TRUE` and `p_value` is `NULL`, the function returns nothing. If `p_omit_null` is `FALSE` and `p_value` is `NULL`, the value null is returned (for example: test:null).
- `p_add_comma`: If set to `TRUE`, a trailing comma is added when a value is returned.

### `add_inline_code (procedure)`

```plsql
procedure add_inline_code (
    p_code in varchar2,
    p_key  in varchar2 default null );
```

This procedure adds a code snippet which is included inline into the HTML output. For example, you use this procedure to add new functions or global variable declarations. Note: if you want to execute code, you should use `APEX_JAVASCRIPT.ADD_ONLOAD_CODE`.

**Parameters**

- `p_code`: The JavaScript code snippet to execute during the onload event.
- `p_key`: Any name to identify the specified code snippet. If specified, the code snippet is added if there has been no other call with the same `p_key`. If `p_key` is `NULL`, the code snippet is always added.

### `add_jet (procedure)`

```plsql
procedure add_jet;
```

This procedure adds the script tag to load the Oracle JET library.

### `add_library (procedure)`

```plsql
procedure add_library (
    p_name                    in varchar2,
    p_directory               in varchar2,
    p_version                 in varchar2 default null,
    p_check_to_add_minified   in boolean  default false,
    p_skip_extension          in boolean  default false,
    p_ie_condition            in varchar2 default null,
    p_requirejs_module        in varchar2 default null,
    p_requirejs_js_expression in varchar2 default null,
    p_requirejs_required      in boolean  default false,
    p_is_module               in boolean  default false,
    p_is_async                in boolean  default false,
    p_is_defer                in boolean  default false,
    p_attributes              in varchar2 default null,
    p_key                     in varchar2 default null );
```

This procedure adds the script tag to load a JavaScript library. If a library has already been added, it will not be added a second time.

**Parameters**

- `p_name`: The name of the JavaScript file. Must not use `.js` when specifying.
- `p_directory`: The directory where the JavaScript library is loaded. Must have a trailing slash.
- `p_version`: The version identifier which should be added to the library name (optional)
- `p_check_to_add_minified`: If `TRUE`, the procedure tests if it is appropriate to add the '.min' extension and adds it if is appropriate. This is added if an application is not running in `DEBUG` mode, and omitted when in `DEBUG` mode.
- `p_skip_extension`: If `TRUE`, the extension .js is NOT added.
- `p_ie_condition`: Note: `p_ie_condition` is desupported and has no effect.
- `p_requirejs_module`: The module name under which the library is registered in `RequireJS`.
- `p_requirejs_js_expression`: The JavaScript expression whose value is exposed as the export of `p_requirejs_module`.
- `p_requirejs_required`: This has to be true if the library uses `RequireJS` in its code to loading other JavaScript files.
- `p_is_module`: If `TRUE`, adds `type="module"` to the script tag.
- `p_is_async`: If `TRUE`, adds attribute `async` to the script tag.
- `p_is_defer`: If `TRUE`, adds attribute `defer` to the script tag. + `defer` cannot be used in combination with `async`. + `defer` should not be used in combination with `type="module"`, as module scripts defer by default
- `p_attributes`: Extra attributes to add to the script tag. Note: Callers are responsible for escaping this parameter.
- `p_key`: Name used to identify if the library has already been loaded. If not specified, the key will default to `p_directory||p_name||p_version`.

### `add_onload_code (procedure)`

```plsql
procedure add_onload_code (
    p_code in varchar2,
    p_key  in varchar2 default null );
```

This procedure adds a JavaScript code snippet to the HTML output which is executed at the onload event.

**Parameters**

- `p_code`: The JavaScript code snippet to execute during the onload event.
- `p_key`: Any name to identify the specified code snippet. If specified, the code snippet is added if there has been no other call with the same `p_key`. If `p_key` is `NULL`, the code snippet is always added.

### `add_requirejs (procedure)`

```plsql
procedure add_requirejs;
```

This procedure adds the script tag to load the RequireJS library.

### `add_requirejs_define (procedure)`

```plsql
procedure add_requirejs_define (
    p_module        in varchar2,
    p_js_expression in varchar2 );
```

This procedure adds a RequireJS define after RequireJS has been loaded to let it know about the existence of a library.

**Parameters**

- `p_module`: The module name under which the library is registered in `RequireJS`.
- `p_js_expression`: The JavaScript expression whose value is exposed as the export of `p_module`.

### `add_value (function)`

```plsql
function add_value (
    p_value     in varchar2,
    p_add_comma in boolean default true )
    return varchar2;
```

**Parameters**

- `p_value`: Text to be escaped and wrapped by double quotation marks.
- `p_add_comma`: If `p_add_comma` is `TRUE`, a trailing comma is added.

**Example**

```plsql
begin
apex_javascript.add_onload_code (
'var lTest = '||apex_javascript.add_value(sys.htf.escape_sc(p_item.attribute_01), FALSE)||';'||chr(10)||
'showMessage(lTest);' );
end;
```

### `add_value (function)`

```plsql
function add_value (
    p_value     in number,
    p_add_comma in boolean default true )
    return varchar2;
```

**Parameters**

- `p_value`: Number to return as JavaScript number.
- `p_add_comma`: If `p_add_comma` is `TRUE`, a trailing comma is added.

### `add_value (function)`

```plsql
function add_value (
    p_value     in boolean,
    p_add_comma in boolean default true )
    return varchar2;
```

**Parameters**

- `p_value`: Boolean to return as JavaScript boolean.
- `p_add_comma`: If `p_add_comma` is `TRUE`, a trailing comma is added.

### `add_value (function)`

```plsql
function add_value (
    p_value     in date,
    p_add_comma in boolean default true )
    return varchar2;
```

**Parameters**

- `p_value`: Date to return as JavaScript Date.
- `p_add_comma`: If `p_add_comma` is `TRUE`, a trailing comma is added.

### `escape (function)`

```plsql
function escape (
    p_text in varchar2 )
    return varchar2;
```

This function escapes text to be used in JavaScript. This function uses `APEX_ESCAPE.JS_LITERAL` to escape characters and provide a reference to that other API. It replaces: + `\` with `\\` + `/` with `\/` + `"` with `\u0022` + `'` with `\u0027` + `tab` with… Note: This function prevents HTML tags from breaking the…

**Parameters**

- `p_text`: The text to be escaped.
