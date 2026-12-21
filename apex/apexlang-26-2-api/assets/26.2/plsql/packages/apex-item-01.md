# APEX_ITEM routines, part 1

[API index](./apex-item.md) · Source `core/htmldb_item.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_ITEM](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_ITEM.html).

### `checkbox (function)`

```plsql
function checkbox (
    p_idx        in number,
    p_value      in varchar2 default null,
    p_attributes in varchar2 default null,
    p_checked_values in varchar2 default null,
    p_checked_values_delimitor in varchar2 default ':',
    p_item_id    in varchar2 default null,
    p_item_label in varchar2 default null)
    return varchar2
    ;
```

Ignore: Obsolete. Please use checkbox2, as per bug #11728071 (Misspelt p_checked_values_delimitor parameter)

### `checkbox2 (function)`

```plsql
function checkbox2 (
    p_idx        in number,
    p_value      in varchar2 default null,
    p_attributes in varchar2 default null,
    p_checked_values in varchar2 default null,
    p_checked_values_delimiter in varchar2 default ':',
    p_item_id    in varchar2 default null,
    p_item_label in varchar2 default null)
    return varchar2
    ;
```

This function returns a HTML form checkbox. It allows you to select a checkbox form element from a query.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Return value of the check box.
- `p_attributes`: Custom HTML arguments added to the HTML input type of checkbox.
- `p_checked_values`: Values to be checked by default. By default a colon-delimited list of values.
- `p_checked_values_delimiter`: Delimits the values in the previous parameter, `p_checked_values`. Defaults to a colon ":" and is used to pass multiple values in one string.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance.
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.

### `date_popup (function)`

```plsql
function date_popup (
    p_idx         in number,
    p_row         in number default null,
    p_value       in date default null,
    p_date_format in varchar2 default 'DD-MON-YYYY',
    p_size        in number default 20,
    p_maxLength   in number default 2000,
    p_attributes  in varchar2 default null,
    p_item_id     in varchar2 default null,
    p_item_label  in varchar2 default null,
    p_display_as  in varchar2 default null)
    return varchar2
    ;
```

Use this function with forms that include date fields. The `DATE_POPUP` function dynamically generates a date field that has a popup calendar button.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_row`: This parameter is deprecated. Anything specified for this value is ignored.
- `p_value`: Value of a filed item. Oracle date datatype.
- `p_date_format`: Oracle date format mask for alternate date displays. Defaults to 'DD-MON-YYYY'.
- `p_size`: Width of text displayed on screen (HTML `width` attribute).
- `p_maxLength`: Determines the maximum number of enterable characters. Becomes the `maxlength` attribute of the <input> HTML tag.
- `p_attributes`: Custom HTML arguments added to the HTML input type.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
- `p_display_as`

### `date_popup2 (function)`

```plsql
function date_popup2 (
    p_idx                   in number,
    p_value                 in date     default null,
    p_date_format           in varchar2 default null,
    p_size                  in number   default 20,
    p_maxLength             in number   default 2000,
    p_attributes            in varchar2 default null,
    p_item_id               in varchar2 default null,
    p_item_label            in varchar2 default null,
    p_default_value         in varchar2 default null,
    p_max_value             in varchar2 default null,
    p_min_value             in varchar2 default null,
    p_show_on               in varchar2 default 'button',
    p_number_of_months      in varchar2 default null,
    p_navigation_list_for   in varchar2 default 'NONE',
    p_year_range            in varchar2 default null,
    p_validation_date       in varchar2 default null
    )
    return varchar2
    ;
```

Use this function with forms that include date fields. The `DATE_POPUP2` function dynamically generates a date field that has a jQuery based popup calendar with button.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Value of a field item. Oracle date datatype.
- `p_date_format`: Oracle date format mask for alternate date displays. Defaults to Application Date Format.
- `p_size`: Width of text displayed on screen (HTML `width` attribute).
- `p_maxLength`: Determines the maximum number of enterable characters. Becomes the `maxlength` attribute of the `<input>` HTML tag.
- `p_attributes`: Custom HTML arguments added to the HTML input type.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
- `p_default_value`: The default date which should be selected in the datepicker.
- `p_max_value`: The maximum date that can be selected from the datepicker.
- `p_min_value`: The minimum date that can be selected from the datepicker.
- `p_show_on`: Determines when the datepicker should be displayed, on button click or on focus of the item or both.
- `p_number_of_months`: Determines number of months to be displayed. Value should be in this array
- `p_navigation_list_for`: Determines if a select list is displayed for Changing Month, Year, or both. Possible values include: `MONTH`, `YEAR`, `MONTH_AND_YEAR`. Default `NULL`.
- `p_year_range`: The range of years to be displayed in the year selection list.
- `p_validation_date`: Used to store the Date value for the which date validation failed.

### `display_and_save (function)`

```plsql
function display_and_save (
    p_idx        in number,
    p_value      in varchar2 default null,
    p_item_id    in varchar2 default null,
    p_item_label in varchar2 default null)
    return varchar2
    ;
```

Use this function to display an item as text, but save its value to session state.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: The current value.
- `p_item_id`: HTML attribute ID for the `<span>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.

### `hidden (function)`

```plsql
function hidden (
    p_idx        in number,
    p_value      in varchar2 default null,
    p_attributes in varchar2 default null,
    p_item_id    in varchar2 default null,
    p_item_label in varchar2 default null)
    return varchar2
    ;
```

This function dynamically generates hidden form items. ! Hidden values will not show up on your dynamically generated HTML page however they will be passed ! to the wwv_flow.accept procedure.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Value of the hidden HTML form element.
- `p_attributes`: Extra HTML parameters you want to add.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.

### `md5_checksum (function)`

```plsql
function md5_checksum (
    p_value01    in varchar2 default null,
    p_value02    in varchar2 default null,
    p_value03    in varchar2 default null,
    p_value04    in varchar2 default null,
    p_value05    in varchar2 default null,
    p_value06    in varchar2 default null,
    p_value07    in varchar2 default null,
    p_value08    in varchar2 default null,
    p_value09    in varchar2 default null,
    p_value10    in varchar2 default null,
    p_value11    in varchar2 default null,
    p_value12    in varchar2 default null,
    p_value13    in varchar2 default null,
    p_value14    in varchar2 default null,
    p_value15    in varchar2 default null,
    p_value16    in varchar2 default null,
    p_value17    in varchar2 default null,
    p_value18    in varchar2 default null,
    p_value19    in varchar2 default null,
    p_value20    in varchar2 default null,
    p_value21    in varchar2 default null,
    p_value22    in varchar2 default null,
    p_value23    in varchar2 default null,
    p_value24    in varchar2 default null,
    p_value25    in varchar2 default null,
    p_value26    in varchar2 default null,
    p_value27    in varchar2 default null,
    p_value28    in varchar2 default null,
    p_value29    in varchar2 default null,
    p_value30    in varchar2 default null,
    p_value31    in varchar2 default null,
    p_value32    in varchar2 default null,
    p_value33    in varchar2 default null,
    p_value34    in varchar2 default null,
    p_value35    in varchar2 default null,
    p_value36    in varchar2 default null,
    p_value37    in varchar2 default null,
    p_value38    in varchar2 default null,
    p_value39    in varchar2 default null,
    p_value40    in varchar2 default null,
    p_value41    in varchar2 default null,
    p_value42    in varchar2 default null,
    p_value43    in varchar2 default null,
    p_value44    in varchar2 default null,
    p_value45    in varchar2 default null,
    p_value46    in varchar2 default null,
    p_value47    in varchar2 default null,
    p_value48    in varchar2 default null,
    p_value49    in varchar2 default null,
    p_value50    in varchar2 default null,
    p_col_sep    in varchar2 default '|',
    p_item_id    in varchar2 default null)
    return varchar2;
```

Use this function for lost update detection. Lost update detection ensures data integrity in applications where data can be accessed concurrently. This function produces hidden form fields with a name attribute equal to `fcs` and as value a MD5 checksum…

**Parameters**

- `p_col_sep`: String used to separate `p_value` inputs. Defaults to `|` (pipe symbol).
- `p_item_id`: ID of the HTML form item.

### `md5_hidden (function)`

```plsql
function md5_hidden (
    p_idx        in number,
    p_value01    in varchar2 default null,
    p_value02    in varchar2 default null,
    p_value03    in varchar2 default null,
    p_value04    in varchar2 default null,
    p_value05    in varchar2 default null,
    p_value06    in varchar2 default null,
    p_value07    in varchar2 default null,
    p_value08    in varchar2 default null,
    p_value09    in varchar2 default null,
    p_value10    in varchar2 default null,
    p_value11    in varchar2 default null,
    p_value12    in varchar2 default null,
    p_value13    in varchar2 default null,
    p_value14    in varchar2 default null,
    p_value15    in varchar2 default null,
    p_value16    in varchar2 default null,
    p_value17    in varchar2 default null,
    p_value18    in varchar2 default null,
    p_value19    in varchar2 default null,
    p_value20    in varchar2 default null,
    p_value21    in varchar2 default null,
    p_value22    in varchar2 default null,
    p_value23    in varchar2 default null,
    p_value24    in varchar2 default null,
    p_value25    in varchar2 default null,
    p_value26    in varchar2 default null,
    p_value27    in varchar2 default null,
    p_value28    in varchar2 default null,
    p_value29    in varchar2 default null,
    p_value30    in varchar2 default null,
    p_value31    in varchar2 default null,
    p_value32    in varchar2 default null,
    p_value33    in varchar2 default null,
    p_value34    in varchar2 default null,
    p_value35    in varchar2 default null,
    p_value36    in varchar2 default null,
    p_value37    in varchar2 default null,
    p_value38    in varchar2 default null,
    p_value39    in varchar2 default null,
    p_value40    in varchar2 default null,
    p_value41    in varchar2 default null,
    p_value42    in varchar2 default null,
    p_value43    in varchar2 default null,
    p_value44    in varchar2 default null,
    p_value45    in varchar2 default null,
    p_value46    in varchar2 default null,
    p_value47    in varchar2 default null,
    p_value48    in varchar2 default null,
    p_value49    in varchar2 default null,
    p_value50    in varchar2 default null,
    p_col_sep    in varchar2 default '|',
    p_item_id    in varchar2 default null)
    return varchar2
    ;
```

This function returns an HTML form hidden value. Hidden values will not show up on your dynamically generated HTML page. However they will be passed to the `wwv_flow.accept` procedure. Use this function for lost update detection. Lost update detection…

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_col_sep`: String used to separate `p_value` inputs. Defaults to `|` (pipe symbol).
- `p_item_id`: ID of the HTML form item.

### `multi_row_update (procedure)`

```plsql
procedure multi_row_update (
    p_mru_string        in varchar2 default null,
    p_region_id         in number   default null
    );
```

This procedure performs a multi row update of a table or view. This procedure can be called using two methods: Method 1: (Complete P_MRU_STRING no region ID) Supply only a complete mru string.…

### `popupkey_from_lov (function)`

```plsql
function popupkey_from_lov (
    p_idx               in number,
    p_value             in varchar2 default null,
    p_lov_name          in varchar2,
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

This function generates a popup key select list from a shared list of values (LOV). Like other available functions in the `APEX_ITEM` package, the `POPUPKEY_FROM_LOV` function is designed to generate forms with `F01` to `F50` form array elements.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Form element current value. This value should be one of the values in the `p_lov_name` parameter.
- `p_lov_name`: Named DYNAMIC LOV used for this popup.
- `p_width`: Width of the text box.
- `p_max_length`: Maximum number of characters that can be entered in the text box.
- `p_form_index`: HTML form on the page in which an item is contained. Defaults to 0 (rarely used). Only use this parameter when it is necessary to embed a custom form in your page template (such as a search field that posts to a…
- `p_escape_html`: Replacements for special characters that require an escaped equivalent: + `<` for `<` + `>` for `>` + `&` for `&` Range of values is `YES` and `NO`. If `YES`, special characters are escaped. This parameter is useful if…
- `p_max_elements`: Limit on the number of rows that can be returned by your query. Limits the performance impact of user searches. By entering a value in this parameter, you force the user to search for a narrower set of results.
- `p_attributes`: Custom HTML arguments added to the HTML input type.
- `p_ok_to_query`: Range of values is `YES` and `NO`. If `YES`, a popup returns first set of rows for the LOV. If `NO`, a search is initiated to return rows.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance.
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.

### `popupkey_from_query (function)`

```plsql
function popupkey_from_query (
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

This function generates a popup key select list from a SQL query. Similar to other available functions in the `APEX_ITEM` package, the `POPUPKEY_FROM_QUERY` function is designed to generate forms with `F01` to `F50` form array elements.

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

### `popup_from_lov (function)`

```plsql
function popup_from_lov (
    p_idx               in number,
    p_value             in varchar2 default null,
    p_lov_name          in varchar2,
    p_width             in varchar2 default null,
    p_max_length        in varchar2 default null,
    p_form_index        in varchar2 default '0',
    p_escape_html       in varchar2 default null,
    p_max_elements      in varchar2 default null,
    p_attributes        in varchar2 default null,
    p_ok_to_query       in varchar2 default 'YES',
    p_item_id           in varchar2 default null,
    p_item_label        in varchar2 default null)
    return varchar2
    ;
```

This function generates an HTML popup select list from an application shared list of values (LOV). Like other available functions in the `APEX_ITEM` package, the `POPUP_FROM_LOV` function is designed to generate forms with `F01` to `F50` form array elements.

**Parameters**

- `p_idx`: Number that determines which `APEX_APPLICATION` global variable is used. Valid range of values is 1 to 50. For example, 1 creates `F01` and 2 creates `F02`. Typically, `p_idx` is a constant for a given column. See also…
- `p_value`: Form element current value. This value should be one of the values in the `p_lov_name` parameter.
- `p_lov_name`: Named DYNAMIC LOV used for this popup.
- `p_width`: Width of the text box.
- `p_max_length`: Maximum number of characters that can be entered in the text box.
- `p_form_index`: HTML form on the page in which an item is contained. Defaults to 0 (rarely used). Only use this parameter when it is necessary to embed a custom form in your page template (such as a search field that posts to a…
- `p_escape_html`: Replacements for special characters that require an escaped equivalent: + `<` for `<` + `>` for `>` + `&` for `&` Range of values is `YES` and `NO`. If `YES`, special characters are escaped. This parameter is useful if…
- `p_max_elements`: Limit on the number of rows that can be returned by your query. Limits the performance impact of user searches. By entering a value in this parameter, you force the user to search for a narrower set of results.
- `p_attributes`: Custom HTML arguments added to the HTML input type.
- `p_ok_to_query`: Range of values is `YES` and `NO`. If `YES`, a popup returns first set of rows for the LOV. If `NO`, a search is initiated to return rows.
- `p_item_id`: HTML attribute ID for the `<input>` tag. Must be unique! Try concatenating some string with rownum. Required for Section 508 compliance.
- `p_item_label`: Creates an invisible label for an item. Used for Section 508 compliance. Class is `hideMe508`.
