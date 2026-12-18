# APEX_ERROR

Source: `core/wwv_flow_error_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_ERROR_API`.

The `APEX_ERROR` package provides the interface declarations and some utility functions for an error handling function, and includes procedures and functions to raise errors in an APEX application.

Full package contracts: [APEX_ERROR](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_ERROR.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_error (procedure)`

```plsql
procedure add_error (
    p_message          in varchar2,
    p_additional_info  in varchar2 default null,
    p_display_location in varchar2,
    p_ignore_ora_error in boolean  default false );
```

**Parameters**

- `p_message`: Displayed error message.
- `p_additional_info`: Additional error information needed if the error is displayed on the error page.
- `p_display_location`: Specifies where the error message is displayed. Use constants "used for `display_location`".
- `p_ignore_ora_error`: If set to `TRUE` and `add_error` is called from an exception handler, remove the original error that caused the exception from the error stack. If set to `FALSE`, retain the original error in the error stack.

### `add_error (procedure)`

```plsql
procedure add_error (
    p_message          in varchar2,
    p_additional_info  in varchar2 default null,
    p_display_location in varchar2,
    p_page_item_name   in varchar2,
    p_ignore_ora_error in boolean  default false );
```

**Parameters**

- `p_message`: Displayed error message.
- `p_additional_info`: Additional error information needed if the error is displayed on the error page.
- `p_display_location`: Specifies where the error message is displayed. Use the constant `apex_error.c_inline_with_field` or `apex_error.c_inline_with_field_and_notif`.
- `p_page_item_name`: Name of the page item on the current page that is highlighted if `apex_error.c_inline_with_field` or `apex_error.c_inline_with_field_and_notif` are used as the display location.
- `p_ignore_ora_error`: If set to `TRUE` and `add_error` is called from an exception handler, remove the original error that caused the exception from the error stack. If set to `FALSE`, retain the original error in the error stack.

### `add_error (procedure)`

```plsql
procedure add_error (
    p_error_code          in varchar2,
    p0                    in varchar2 default null,
    p1                    in varchar2 default null,
    p2                    in varchar2 default null,
    p3                    in varchar2 default null,
    p4                    in varchar2 default null,
    p5                    in varchar2 default null,
    p6                    in varchar2 default null,
    p7                    in varchar2 default null,
    p8                    in varchar2 default null,
    p9                    in varchar2 default null,
    p_escape_placeholders in boolean  default true,
    p_additional_info     in varchar2 default null,
    p_display_location    in varchar2,
    p_page_item_name      in varchar2,
    p_ignore_ora_error    in boolean  default false );
```

**Parameters**

- `p_error_code`: Name of shared component text message. p0 ... p9: Values for `%0` through `%9` placeholders defined in the text message.
- `p_escape_placeholders`: If set to `TRUE`, the values provided in `p0` through `p9` are escaped with `sys.htf.escape_sc` before replacing the placeholder in the text message. If set to `FALSE`, values are not escaped.
- `p_additional_info`: Additional error information needed if the error is displayed on the error page.
- `p_display_location`: Specifies where the error message is displayed. Use the constants defined for `p_display_location`.
- `p_page_item_name`: Name of the page item on the current page that is highlighted if `apex_error.c_inline_with_field` or `apex_error.c_inline_with_field_and_notif` are used as the display location.
- `p_ignore_ora_error`: If set to `TRUE` and `add_error` is called from an exception handler, remove the original error that caused the exception from the error stack. If set to `FALSE`, retain the original error in the error stack.

### `add_error (procedure)`

```plsql
procedure add_error (
    p_message          in varchar2,
    p_additional_info  in varchar2 default null,
    p_display_location in varchar2,
    p_region_id        in number,
    p_column_alias     in varchar2 default null,
    p_row_num          in number,
    p_ignore_ora_error in boolean  default false );
```

**Parameters**

- `p_message`: Displayed error message.
- `p_additional_info`: Additional error information needed if the error is displayed on the error page.
- `p_display_location`: Specifies where the error message is displayed. Use the constant `apex_error.c_inline_with_field` or `apex_error.c_inline_with_field_and_notif`.
- `p_region_id`: The ID of a tabular form region on the current page. The ID can be read from the view `APEX_APPLICATION_PAGE_REGIONS`.
- `p_column_alias`: Name of a tabular form column alias defined for `p_region_id` that is highlighted if `apex_error.c_inline_with_field` or `apex_error.c_inline_with_field_and_notif` are used as a display location.
- `p_row_num`: Number of the tabular form row where the error occurred.
- `p_ignore_ora_error`: If set to `TRUE` and `add_error` is called from an exception handler, remove the original error that caused the exception from the error stack. If set to `FALSE`, retain the original error in the error stack.

### `add_error (procedure)`

```plsql
procedure add_error (
    p_error_code          in varchar2,
    p0                    in varchar2 default null,
    p1                    in varchar2 default null,
    p2                    in varchar2 default null,
    p3                    in varchar2 default null,
    p4                    in varchar2 default null,
    p5                    in varchar2 default null,
    p6                    in varchar2 default null,
    p7                    in varchar2 default null,
    p8                    in varchar2 default null,
    p9                    in varchar2 default null,
    p_escape_placeholders in boolean  default true,
    p_additional_info     in varchar2 default null,
    p_display_location    in varchar2,
    p_region_id           in number,
    p_column_alias        in varchar2 default null,
    p_row_num             in number,
    p_ignore_ora_error    in boolean  default false );
```

**Parameters**

- `p_error_code`: Name of shared component text message. p0 ... p9: Values for `%0` through `%9` placeholders defined in the text message.
- `p_escape_placeholders`: If set to `TRUE`, the values provided in `p0` through `p9` are escaped with `sys.htf.escape_sc` before replacing the placeholder in the text message. If set to `FALSE`, values are not escaped.
- `p_additional_info`: Additional error information needed if the error is displayed on the error page.
- `p_display_location`: Specifies where the error message is displayed. Use the constants defined for `p_display_location`.
- `p_region_id`: The ID of the tabular form region on the current page. The ID can be read from the view `APEX_APPLICATION_PAGE_REGIONS`.
- `p_column_alias`: The name of the tabular form column alias defined for `p_region_id` that is highlighted if `apex_error.c_inline_with_field` or `apex_error.c_inline_with_field_and_notif` are used as a display location.
- `p_row_num`: Number of the tabular form row where the error occurred.
- `p_ignore_ora_error`: If set to `TRUE` and `add_error` is called from an exception handler, remove the original error that caused the exception from the error stack. If set to `FALSE`, retain the original error in the error stack.

### `auto_set_associated_item (procedure)`

```plsql
procedure auto_set_associated_item (
    p_error_result in out nocopy t_error_result,
    p_error        in            t_error );
```

This procedure tries to automatically set the associated page item/tabular form column based on a constraint contained in the ORA Error message. It performs the following: 1) The constraint is identified by searching for the pattern (schema.constraint) 2)…

**Parameters**

- `p_error_result`: The result variable of your error handling function.
- `p_error`: The `p_error` parameter of your error handling function.

### `debug_error (procedure)`

```plsql
procedure debug_error (
    p_error in t_error );
```

Writes the data of the error to the debug output.

### `extract_constraint_name (function)`

```plsql
function extract_constraint_name (
    p_error          in t_error,
    p_include_schema in boolean default false )
    return varchar2;
```

This function tries to extract a constraint name contained in `p_error.ora_sqlerrm`. The constraint has to match the pattern (schema.constraint).

**Parameters**

- `p_error`: The p_error parameter of your error handling function.
- `p_include_schema`: If set to `TRUE`, the result is prefixed with the schema name. For example: `HR.DEMO_PRODUCT_INFO_PK`. If set to `FALSE`, only the constraint name is returned.

**Returns:** If `p_include_schema` is set to `TRUE`, the result will be prefixed with the schema name (for example: `HR.DEMO_PRODUCT_INFO_PK`), if set to `FALSE`,only the constraint name will be returned.

### `get_aria_error_attributes (function)`

```plsql
function get_aria_error_attributes (
    p_item_name in varchar2 )
    return varchar2;
```

This function returns a string containing the relevant ARIA attributes for an item that has errors, only when running in screen reader mode.

### `get_error_count (function)`

```plsql
function get_error_count return pls_integer;
```

This function returns the number of errors on the stack.

### `get_first_ora_error_text (function)`

```plsql
function get_first_ora_error_text (
    p_error            in t_error,
    p_include_error_no in boolean default false )
    return varchar2;
```

This function returns the first ORA Error message text, stored in `p_error.ora_sqlerrm`.

**Parameters**

- `p_error`: The `p_error` parameter of your error handling function.
- `p_include_error_no`: If set to `TRUE`, ORA-xxxx is included in the returned error message. If set to `FALSE`, only the error message text is returned.

**Returns:** The first ORA Error message text stored in `p_error.ora_sqlerrm`. If `p_error.ora_sqlerrm` doesn't contain a value, `NULL` is returned. Only if `p_include_error_no` is set to `TRUE`, ORA-xxxx: will be included in the returned error…

### `have_errors_occurred (function)`

```plsql
function have_errors_occurred return boolean;
```

This function returns `TRUE` if (inline) errors have occurred and `FALSE` if no error has occurred.

**Returns:** Returns `TRUE` if (inline) errors have occurred and `FALSE` if no error has occurred.

### `init_error_result (function)`

```plsql
function init_error_result (
    p_error in t_error )
    return t_error_result;
```

This function returns the `t_error_result` record initialized with the values stored in `p_error`. Note: This function should be used for initialization to be compatible with future changes in `t_error_result` and to properly initialize them.

**Parameters**

- `p_error`: The `p_error` parameter of your error handling function.

**Returns:** Reruns the `t_error_result` record initialized with the values stored in `p_error`.
