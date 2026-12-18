# APEX_ITEM routines, part 2

[API index](./apex-item.md) · Source `core/htmldb_item.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_ITEM](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_ITEM.html).

### `popup_from_query (function)`

```plsql
function popup_from_query (
    p_idx               in number,
    p_value             in varchar2 default null,
    p_lov_query         in varchar2,
    p_width             in varchar2 default null,
    p_max_length        in varchar2 default null,
    p_form_index        in varchar2 default '0',
    p_escape_html       in varchar2 default null,
    p_max_elements      in varchar2 default null,
    p_attributes        in varchar2 default null,
    p_ok_to_query       in varchar2 default 'YES',
    p_item_id           in varchar2 default null,
    p_item_label        in varchar2 default null
    )
    return varchar2
    ;
```

Generates an HTML popup select list from a query. This function is designed to generate forms with `F01` to `F50` form array elements.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Form element current value. This value should be one of the values in the `p_lov_query` parameter.
- `p_lov_query`: SQL query that is expected to select two columns (a display column, and a return column). For example: `SELECT dname, deptno FROM dept`.
- `p_width`: Width of the text box.
- `p_max_length`: Maximum number of characters that can be entered in the text box.
- `p_form_index`: HTML form on the page in which an item is contained. Defaults to 0 (rarely used). Only use this parameter when it is necessary to embed a custom form in your page template (such as a search field that posts to a…
- `p_escape_html`: Replacements for special characters that require an escaped equivalent: + `<` for `<` + `>` for `>` + `&` for `&` Range of values is `YES` and `NO`. If `YES`, special characters are escaped. This parameter is useful if…
- `p_max_elements`: Limit on the number of rows that can be returned by your query. Limits the performance impact of user searches. By entering a value in this parameter, you force the user to search for a narrower set of results.
- `p_attributes`: Custom HTML arguments added to the HTML input type.
- `p_ok_to_query`: Range of values is `YES` and `NO`. If `YES`, a popup returns first set of rows for the LOV. If `NO`, a search is initiated to return rows.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance.
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.

### `radiogroup (function)`

```plsql
function radiogroup (
    p_idx        in number,
    p_value      in varchar2 default null,
    p_selected_value in varchar2 default null,
    p_display      in varchar2 default null,
    p_attributes   in varchar2 default null,
    p_onBlur       in varchar2 default null,
    p_onChange     in varchar2 default null,
    p_onFocus      in varchar2 default null,
    p_item_id      in varchar2 default null,
    p_item_label   in varchar2 default null
    )
    return varchar2
    ;
```

This function generates a radio group from a SQL query.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically the `p_idx` argument is constant for a given…
- `p_value`: When selected, return this value.
- `p_selected_value`: Default selected value.
- `p_display`: Text to display next to the radio option.
- `p_attributes`: Extra HTML parameters you want to add.
- `p_onBlur`: JavaScript to execute in the onBlur event.
- `p_onChange`: JavaScript to execute in the onChange event.
- `p_onFocus`: JavaScript to execute in the onFocus event.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.

### `select_list (function)`

```plsql
function select_list (
    p_idx         in number,
    p_value       in varchar2 default null,
    p_list_values in varchar2 default null,
    p_attributes  in varchar2 default null,
    p_show_null   in varchar2 default 'NO',
    p_null_value  in varchar2 default '%null%',
    p_null_text   in varchar2 default '%',
    p_item_id     in varchar2 default null,
    p_item_label  in varchar2 default null,
    p_show_extra  in varchar2 default 'YES'
) return varchar2;
```

This function dynamically generates a static select list. This function is designed to generate forms with `F01` to `F50` form array elements.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Current value. This value should be a value in the `p_list_values` parameter.
- `p_list_values`: List of static values separated by commas. Displays values and returns values that are separated by semicolons (`display1;Return1,Display2;Return2`). Note that this is only available in the `SELECT_LIST` function.
- `p_attributes`: Custom HTML arguments added to the HTML
- `p_show_null`: Extra select option to enable the NULL selection. Range of values is `YES` and `NO`.
- `p_null_value`: Value to be returned when a user selects the `NULL` option. Only relevant when `p_show_null` equals `YES`.
- `p_null_text`: Value to be displayed when a user selects the `NULL` option. Only relevant when `p_show_null` equals `YES`.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
- `p_show_extra`: Shows the current value even if the value of `p_value` is not located in the select list.

### `select_list_from_lov (function)`

```plsql
function select_list_from_lov (
    p_idx         in number,
    p_value       in varchar2 default null,
    p_lov         in varchar2,
    p_attributes  in varchar2 default null,
    p_show_null   in varchar2 default 'YES',
    p_null_value  in varchar2 default '%null%',
    p_null_text   in varchar2 default '%',
    p_item_id     in varchar2 default null,
    p_item_label  in varchar2 default null,
    p_show_extra  in varchar2 default 'YES')
    return varchar2
    ;
```

This function dynamically generates select lists from a shared list of values (LOV). Similar to other functions available in the `APEX_ITEM` package, these select list functions are designed to generate forms with `F01` to `F50` form array elements. This… Note: This procedure is designed to be called from within a…

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Current value. This value should be a value in the `p_lov` parameter.
- `p_lov`: Text name of an application list of values. This list of values must be defined in your application.
- `p_attributes`: Extra HTML arguments you wish to add.
- `p_show_null`: Extra select option to enable the `NULL` selection. Range of values is `YES` and `NO`.
- `p_null_value`: Value to be returned when a user selects the `NULL` option. Only relevant when `p_show_null` equals `YES`.
- `p_null_text`: Value to be displayed when a user selects the `NULL` option. Only relevant when `p_show_null` equals `YES`.
- `p_item_id`: HTML attribute ID for the `<select>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
- `p_show_extra`: Shows the current value even if the value of `p_value` is not located in the select list.

### `select_list_from_lov_xl (function)`

```plsql
function select_list_from_lov_xl (
    p_idx         in number,
    p_value       in varchar2 default null,
    p_lov         in varchar2,
    p_attributes  in varchar2 default null,
    p_show_null   in varchar2 default 'YES',
    p_null_value  in varchar2 default '%null%',
    p_null_text   in varchar2 default '%',
    p_item_id     in varchar2 default null,
    p_item_label  in varchar2 default null,
    p_show_extra  in varchar2 default 'YES')
    return clob
    ;
```

This function dynamically generates select lists from a shared list of values (LOV). Similar to other functions available in the `APEX_ITEM` package, these select list functions are designed to generate forms with `F01` to `F50` form array elements. This… Note: This procedure designed to be called from within a page…

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Current value. This value should be a value in the `p_lov` parameter.
- `p_lov`: Text name of an application list of values. This list of values must be defined in your application.
- `p_attributes`: Extra HTML arguments you wish to add.
- `p_show_null`: Extra select option to enable the `NULL` selection. Range of values is `YES` and `NO`.
- `p_null_value`: Value to be returned when a user selects the `NULL` option. Only relevant when `p_show_null` equals `YES`.
- `p_null_text`: Value to be displayed when a user selects the `NULL` option. Only relevant when `p_show_null` equals `YES`.
- `p_item_id`: HTML attribute ID for the `<select>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
- `p_show_extra`: Shows the current value even if the value of `p_value` is not located in the select list.

### `select_list_from_query (function)`

```plsql
function select_list_from_query (
    p_idx         in number,
    p_value       in varchar2 default null,
    p_query       in varchar2,
    p_attributes  in varchar2 default null,
    p_show_null   in varchar2 default 'YES',
    p_null_value  in varchar2 default '%null%',
    p_null_text   in varchar2 default '%',
    p_item_id     in varchar2 default null,
    p_item_label  in varchar2 default null,
    p_show_extra  in varchar2 default 'YES'
) return varchar2;
```

This function dynamically generates a select list from a query. Similar to other functions available in the `APEX_ITEM` package, these select list functions are designed to generate forms with `F01` to `F50` form array elements. Note: This procedure is designed to be called from within a page region or page process.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Current value. This value should be a value in the `p_query` parameter.
- `p_query`: SQL query that is expected to select two columns, a display column, and a return column. For example: `SELECT dname, deptno FROM dept`. Note that this is used only by the `SELECT_LIST_FROM_QUERY` function. Also note,…
- `p_attributes`: Custom HTML arguments added to the HTML input type.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
- `p_show_null`: Extra select option to enable the NULL selection. Range of values is `YES` and `NO`.
- `p_null_value`: Value to be returned when a user selects the `NULL` option. Only relevant when `p_show_null` equals `YES`.
- `p_null_text`: Value to be displayed when a user selects the `NULL` option. Only relevant when `p_show_null` equals `YES`.
- `p_item_id`: HTML attribute ID for the `<select>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
- `p_show_extra`: Shows the current value even if the value of `p_value` is not located in the select list.

### `select_list_from_query_xl (function)`

```plsql
function select_list_from_query_xl (
    p_idx         in number,
    p_value       in varchar2 default null,
    p_query       in varchar2,
    p_attributes  in varchar2 default null,
    p_show_null   in varchar2 default 'YES',
    p_null_value  in varchar2 default '%null%',
    p_null_text   in varchar2 default '%',
    p_item_id     in varchar2 default null,
    p_item_label  in varchar2 default null,
    p_show_extra  in varchar2 default 'YES'
) return clob;
```

This function is the same as `SELECT_LIST_FROM_QUERY`, but its return value is a CLOB. This allows its use in SQL queries where you need to handle a column value longer than 4000 characters. Returned values will be limited to 32K. Similar to other functions…

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Current value. This value should be a value in the `p_query` parameter.
- `p_query`: SQL query that is expected to select two columns, a display column, and a return column. For example: `SELECT dname, deptno FROM dept`. Note that this is used only by the `SELECT_LIST_FROM_QUERY` function. Also note,…
- `p_attributes`: Custom HTML arguments added to the HTML input type.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
- `p_show_null`: Extra select option to enable the NULL selection. Range of values is `YES` and `NO`.
- `p_null_value`: Value to be returned when a user selects the `NULL` option. Only relevant when `p_show_null` equals `YES`.
- `p_null_text`: Value to be displayed when a user selects the `NULL` option. Only relevant when `p_show_null` equals `YES`.
- `p_item_id`: HTML attribute ID for the `<select>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
- `p_show_extra`: Shows the current value even if the value of `p_value` is not located in the select list.

### `switch (function)`

```plsql
function switch (
    p_idx        in number,
    p_value      in varchar2,
    p_on_value   in varchar2 default 'Y',
    p_on_label   in varchar2 default 'Yes',
    p_off_value  in varchar2 default 'N',
    p_off_label  in varchar2 default 'No',
    p_item_id    in varchar2 default null,
    p_item_label in varchar2,
    p_attributes in varchar2 default null ) return varchar2;
```

This function dynamically generates a flip toggle item. If On/Off value and label are not passed, it renders Yes/No toggle. This function is designed to generate forms with `F01` to `F50` form array elements.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Form element current value.
- `p_on_value`: The value of the item if the user picks the `On` option.
- `p_on_label`: The display text for the `On` option.
- `p_off_value`: The value of the item if the user picks the `Off` option.
- `p_off_label`: The display text for the `Off` option.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance.
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
- `p_attributes`: Additional HTML attributes to use for the form item.

**Example**

```plsql
select
ename                                                         "name",
apex_item.switch (
p_idx => 1,
p_value => 'n',
p_item_id => 'IS_MANAGER'||rownum,
p_item_label => apex_escape.html(ename)||': is manager' ) "is manager"
from emp;
```

### `text (function)`

```plsql
function text (
    p_idx        in number,
    p_value      in varchar2 default null,
    p_size       in number default 20,
    p_maxLength  in number default 2000,
    p_attributes in varchar2 default null,
    p_item_id    in varchar2 default null,
    p_item_label in varchar2 default null)
    return varchar2
    ;
```

This function generates text fields (or text input form items) from a SQL query.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Value of a text field item.
- `p_size`: Width of text displayed on screen (HTML `width` attribute).
- `p_maxLength`: Maximum number of characters that can be entered in the text box.
- `p_attributes`: Custom HTML arguments added to the HTML input type.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.

### `textarea (function)`

```plsql
function textarea (
    p_idx        in number,
    p_value      in varchar2 default null,
    p_rows       in number default 4,
    p_cols       in number default 40,
    p_attributes in varchar2 default null,
    p_item_id    in varchar2 default null,
    p_item_label in varchar2 default null)
    return varchar2
    ;
```

This function creates text areas.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Text displayed in HTML textarea.
- `p_rows`: Height of the textarea (HTML `rows` attribute).
- `p_cols`: Width of text displayed on screen (HTML `cols` attribute).
- `p_attributes`: Custom HTML arguments added to the HTML input type.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.

### `text_from_lov (function)`

```plsql
function text_from_lov (
    p_value       in varchar2 default null,
    p_lov         in varchar2,
    p_null_text   in varchar2 default '%')
    return varchar2;
```

Displays an item as text, deriving the display value of the named LOV.

**Parameters**

- `p_value`: Value of a field item. Note that if `p_value` is not located in the list of values, `p_null_text` is displayed.
- `p_lov`: Text name of a shared list of values. This list of values must be defined in your application.
- `p_null_text`: Value displayed when the value of the field item is `NULL`.

### `text_from_lov_query (function)`

```plsql
function text_from_lov_query (
    p_value       in varchar2 default null,
    p_query       in varchar2,
    p_null_text   in varchar2 default '%')
    return varchar2;
```

Displays an item as text, deriving the display from a list of values query.

**Parameters**

- `p_value`: Value of a field item. Note that if `p_value` is not located in the list of values, `p_null_text` is displayed.
- `p_query`: SQL query that is expected to select two columns, a display column and a return column. For example: ``` select dname, deptno from dept; ``` Note if only one column is specified in the select clause of this query, the…
- `p_null_text`: Value displayed when the value of the field item is `NULL`.
