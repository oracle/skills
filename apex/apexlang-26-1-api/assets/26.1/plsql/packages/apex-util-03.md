# APEX_UTIL routines, part 3

[API index](./apex-util.md) · Source `core/htmldb_util.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_UTIL](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_UTIL.html).

### `get_group_name (function)`

```plsql
function get_group_name (
   p_group_id            in varchar2 )
   return varchar2;
```

**Parameters**

- `p_group_id`: Identifies the ID of a user group in the workspace.

### `get_group_name (function)`

```plsql
function get_group_name (
   p_group_id            in number )
   return varchar2;
```

**Parameters**

- `p_group_id`: Identifies the numeric ID of a user group in the workspace.

### `get_hash (function)`

```plsql
function get_hash (
    p_values in wwv_flow_t_varchar2,
    p_salted in boolean default true )
    return varchar2;
```

This function computes a hash value for all given values. Use this function to implement lost update detection for data records.

**Parameters**

- `p_values`: The input values.
- `p_salted`: If true (the default), salt hash with internal session information.

### `get_high_contrast_mode_toggle (function)`

```plsql
function get_high_contrast_mode_toggle (
    p_on_message  in varchar2 default null,
    p_off_message in varchar2 default null)
    return varchar2;
```

This function returns a link to the current page to turn on or off, toggle, the mode. For example, if you are in standard mode, this function returns a link that when clicked switches the high contrast mode on. Note: There are also two translatable system messages that can be overridden at application level to change…

**Parameters**

- `p_on_message`: Optional text used for the link to switch to high contrast mode, when you are in standard mode. If this parameter is not passed, the default 'Set High Contrast Mode On' text is returned in the link.
- `p_off_message`: Optional text used for the link to switch to standard mode, when you are in high contrast mode. If this parameter is not passed, the default 'Set High Contrast Mode Off' text is returned in the link.

### `get_last_name (function)`

```plsql
function get_last_name (
   p_username            in varchar2)
   return varchar2;
```

This function returns the `LAST_NAME` field stored in the named user account record. Note: This function only works with the standard user management system. If you use it in applications with other user repositories, this API will not return useful information.

**Parameters**

- `p_username`: The user name in the account.

### `get_numeric_session_state (function)`

```plsql
function get_numeric_session_state (
    p_item in varchar2)
    return number;
```

This function returns the numeric value in session state for a given numeric item. You can use this function in Oracle APEX applications wherever you can use PL/SQL or SQL. You can also use the shorthand function `NV` in place of…

**Parameters**

- `p_item`: Case insensitive name of the numeric item for which you wish to have the session state fetched.

### `get_preference (function)`

```plsql
function get_preference (
    p_preference   in varchar2 default null,
    p_user         in varchar2 default v('USER'))
    return varchar2;
```

This function retrieves the value of a previously saved preference for a given user.

**Parameters**

- `p_preference`: The name of the preference to retrieve the value of.
- `p_user`: User for whom the preference is being retrieved.

### `get_print_document (function)`

```plsql
function get_print_document (
    p_report_data         in clob,
    p_report_layout       in clob,
    p_report_layout_type  in varchar2 default 'xsl-fo',
    p_document_format     in varchar2 default 'pdf',
    p_print_server        in varchar2 default null
) return blob;
```

! Function Signature 1 in package. ! Function Signature 4 in public documentation.

**Parameters**

- `p_report_data`: XML based report data, must be encoded in UTF-8.
- `p_report_layout`: Report layout in XSL-FO or RTF format.
- `p_report_layout_type`: Defines the report layout type, that is `xsl-fo` or `rtf`.
- `p_document_format`: Defines the document format, that is `pdf`, `rtf`, `xls`, `htm`, or `xml`.
- `p_print_server`: URL of of the print server. If not specified, the print server is derived from preferences.

### `get_print_document (function)`

```plsql
function get_print_document (
    p_report_data         in blob,
    p_report_layout       in clob,
    p_report_layout_type  in varchar2 default 'xsl-fo',
    p_document_format     in varchar2 default 'pdf',
    p_print_server        in varchar2 default null
) return blob;
```

! Function Signature 2 in package. ! Function Signature 1 in public documentation.

**Parameters**

- `p_report_data`: XML based report data, must be encoded in UTF-8.
- `p_report_layout`: Report layout in XSL-FO or RTF format.
- `p_report_layout_type`: Defines the report layout type, that is `xsl-fo` or `rtf`.
- `p_document_format`: Defines the document format, that is `pdf`, `rtf`, `xls`, `htm`, or `xml`.
- `p_print_server`: URL of of the print server. If not specified, the print server is derived from preferences.

### `get_print_document (function)`

```plsql
function get_print_document (
    p_application_id      in number,
    p_report_query_name   in varchar2,
    p_report_layout_name  in varchar2 default null,
    p_report_layout_type  in varchar2 default 'xsl-fo',
    p_document_format     in varchar2 default 'pdf',
    p_print_server        in varchar2 default null
) return blob;
```

! Function Signature 3 in package. ! Function Signature 2 in public documentation.

**Parameters**

- `p_application_id`: Defines the application ID of the report query.
- `p_report_query_name`: Name of the report query (stored under application's Shared Components).
- `p_report_layout_name`: Name of the report layout (stored under application's Shared Components). If `p_report_layout_name` is not specified, the layout associated with report query will be used.
- `p_report_layout_type`: Defines the report layout type, that is `xsl-fo` or `rtf`.
- `p_document_format`: Defines the document format, that is `pdf`, `rtf`, `xls`, `htm`, or `xml`.
- `p_print_server`: URL of of the print server. If not specified, the print server is derived from preferences.

### `get_print_document (function)`

```plsql
function get_print_document (
    p_application_id      in number,
    p_report_query_name   in varchar2,
    p_report_layout       in clob,
    p_report_layout_type  in varchar2 default 'xsl-fo',
    p_document_format     in varchar2 default 'pdf',
    p_print_server        in varchar2 default null
) return blob;
```

! Function Signature 4 in package. ! Function Signature 3 in public documentation.

**Parameters**

- `p_application_id`: Defines the application ID of the report query.
- `p_report_query_name`: Name of the report query (stored under application's Shared Components).
- `p_report_layout`: Report layout in XSL-FO or RTF format.
- `p_report_layout_type`: Defines the report layout type, that is `xsl-fo` or `rtf`.
- `p_document_format`: Defines the document format, that is `pdf`, `rtf`, `xls`, `htm`, or `xml`.
- `p_print_server`: URL of of the print server. If not specified, the print server is derived from preferences.

### `get_screen_reader_mode_toggle (function)`

```plsql
function get_screen_reader_mode_toggle (
    p_on_message  in varchar2 default null,
    p_off_message in varchar2 default null)
    return varchar2;
```

This function returns a link to the current page to turn on or off, toggle, the mode. For example, if you are in standard mode, this function returns a link that when clicked switches the screen reader mode on.

**Parameters**

- `p_on_message`: Optional text used for the link to switch to screen reader mode, when you are in standard mode. If this parameter is not passed, the default 'Set Screen Reader Mode On' text is returned in the link.
- `p_off_message`: Optional text used for the link to switch to standard mode, when you are in screen reader mode. If this parameter is not passed, the default 'Set Screen Reader Mode Off' text is returned in the link.

### `get_session_lang (function)`

```plsql
function get_session_lang
    return varchar2;
```

This function returns the language setting for the current user in the current Oracle APEX session. Note: This is only relevant when the application language is derived from 'Session'.

### `get_session_state (function)`

```plsql
function get_session_state (
    p_item  in varchar2)
    return varchar2;
```

This function returns the value in session state for a given item. You can use this function in your Oracle APEX applications wherever you can use PL/SQL or SQL. You can also use the shorthand function `V` in place of `APEX_UTIL.GET_SESSION_STATE`. Tip: For…

**Parameters**

- `p_item`: The case insensitive name of the item for which you wish to have the session state fetched.

### `get_session_territory (function)`

```plsql
function get_session_territory
    return varchar2;
```

This function returns the territory setting for the current user in the current Oracle APEX session.

### `get_session_time_zone (function)`

```plsql
function get_session_time_zone return varchar2;
```

This function returns the time zone for the current user in the current Oracle APEX session. This value is `NULL` if the time zone is not explicitly set by using `APEX_UTIL.SET_SESSION_TIME_ZONE` or if an application's automatic time zone attribute is…

### `get_since (function)`

```plsql
function get_since(
    p_date  in date,
    p_short in boolean default false )
    return varchar2;
```

**Parameters**

- `p_date`: The date that is used to compute the time from `p_date` until `sysdate`.
- `p_short`: Boolean parameter to get the short since format. e.g. "10h" instead of "10 hours ago".

### `get_since (function)`

```plsql
function get_since(
    p_value in timestamp,
    p_short in boolean default false )
    return varchar2;
```

**Parameters**

- `p_value`: The timestamp that is used to compute the time from `p_value` until `sysdate`.
- `p_short`: Boolean parameter to get the short since format. e.g. "10h" instead of "10 hours ago".

### `get_since (function)`

```plsql
function get_since(
    p_value in timestamp with time zone,
    p_short in boolean default false )
    return varchar2;
```

**Parameters**

- `p_value`: The timestamp that is used to compute the time from `p_value` until `sysdate`.
- `p_short`: Boolean parameter to get the short since format. e.g. "10h" instead of "10 hours ago".

### `get_since (function)`

```plsql
function get_since(
    p_value in timestamp with local time zone,
    p_short in boolean default false )
    return varchar2;
```

**Parameters**

- `p_value`: The timestamp that is used to compute the time from `p_value` until `sysdate`.
- `p_short`: Boolean parameter to get the short since format. e.g. "10h" instead of "10 hours ago".

### `get_since (function)`

```plsql
function get_since(
    p_date  in date,
    p_short in varchar2)
    return varchar2;
```

**Parameters**

- `p_date`: The date that is used to compute the time from `p_date` until `sysdate`.
- `p_short`: 'Y' or 'N' parameter to get the short since format. e.g. "10h" instead of "10 hours ago".

### `get_since (function)`

```plsql
function get_since(
    p_value in timestamp,
    p_short in varchar2 )
    return varchar2;
```

**Parameters**

- `p_value`: The timestamp that is used to compute the time from `p_date` until `sysdate`.
- `p_short`: 'Y' or 'N' parameter to get the short since format. e.g. "10h" instead of "10 hours ago".

### `get_since (function)`

```plsql
function get_since(
    p_value in timestamp with time zone,
    p_short in varchar2 )
    return varchar2;
```

**Parameters**

- `p_value`: The timestamp that is used to compute the time from `p_date` until `sysdate`.
- `p_short`: 'Y' or 'N' parameter to get the short since format. e.g. "10h" instead of "10 hours ago".

### `get_since (function)`

```plsql
function get_since(
    p_value in timestamp with local time zone,
    p_short in varchar2 )
    return varchar2;
```

**Parameters**

- `p_value`: The timestamp that is used to compute the time from `p_date` until `sysdate`.
- `p_short`: 'Y' or 'N' parameter to get the short since format. e.g. "10h" instead of "10 hours ago".

### `get_supporting_object_script (function)`

```plsql
function get_supporting_object_script(
    p_application_id  in number,
    p_script_type     in varchar2 ) return clob;
```

This function gets supporting object scripts defined in an application. Note: The workspace ID must be set before the call.

**Parameters**

- `p_application_id`: The application ID to get supporting objects from.
- `p_script_type`: The supporting objects script type. Valid values are: - `apex_util.c_install_script` - `apex_util.c_upgrade_script` - `apex_util. c_deinstall_script`

### `get_supporting_object_script (procedure)`

```plsql
procedure get_supporting_object_script(
    p_application_id  in number,
    p_script_type     in varchar2,
    p_output_type     in varchar2 default c_output_as_dbms_output );
```

This procedure gets supporting object scripts and outputs to `sys.dbms_output` buffer or download as a file. Note: The workspace ID must be set before the call.

**Parameters**

- `p_application_id`: The application ID to get supporting objects from.
- `p_script_type`: The supporting objects script type. Valid values are: - `apex_util.c_install_script` - `apex_util.c_upgrade_script` - `apex_util. c_deinstall_script`
- `p_output_type`: The script can be output to `sys.dbms_output` buffer or download as a file. Valid values are `c_output_as_dbms_output` and `c_output_as_file`. The default is `c_output_as_dbms_output`.

### `get_timeframe (function)`

```plsql
function get_timeframe (
    p_days in number default null)
    return varchar2;
```

This function is used to get a string representation of time in days, for example: 5 days, 2 weeks, 8 seconds.

**Parameters**

- `p_days`: numeric number of days

### `get_username (function)`

```plsql
function get_username (
   p_userid              in number)
   return varchar2;
```

This function returns the user name of a user account identified by a numeric ID. Note: This function only works with the standard user management system. If you use it in applications with other user repositories, this API will not return useful information.

**Parameters**

- `p_userid`: Identifies the numeric ID of a user account in the workspace.

### `get_user_id (function)`

```plsql
function get_user_id (
   p_username            in varchar2)
   return number;
```

This function returns the numeric ID of a named user in the workspace. Note: This function only works with the standard user management system. If you use it in applications with other user repositories, this API will not return useful information.

**Parameters**

- `p_username`: Identifies the name of a user in the workspace.

### `get_user_roles (function)`

```plsql
function get_user_roles (
    p_username              in varchar2)
    return varchar2;
```

This function returns the `DEVELOPER_ROLE` field stored in the named user account record.

**Parameters**

- `p_username`: Identifies a user name in a user account.

### `get_uuid (function)`

```plsql
function get_uuid
    return varchar2;
```

Used to get return a uuid formatted guid

### `host_url (function)`

```plsql
function host_url(
    p_option          in varchar2 default null )
    return varchar2;
```

This function returns the URL to the Oracle APEX instance, depending on the option passed.

**Parameters**

- `p_option`: Specifies the parts of the URL to include. Possible values for `p_option` include: + `NULL:` Return URL up to port number. For example: `https://example.com:7778` + `SCRIPT:` Return URL to include script name. For…

### `html_pct_graph_mask (function)`

```plsql
function html_pct_graph_mask (
    p_number            in number   default null,
    p_size              in number   default 100,
    p_background        in varchar2 default null,
    p_bar_background    in varchar2 default null,
    p_format            in varchar2 default null,
    p_aria_labelledby   in varchar2 default null,
    p_aria_label        in varchar2 default null)
    return varchar2;
```

Use this function to scale a graph. This function can also be used by classic and interactive reports with format mask of `GRAPH`. This generates a `<div>` tag with inline styles

**Parameters**

- `p_number`: A number between 0 and 100. Number outside the range 0 to 100 will result in a `NULL` return.
- `p_size`: The width of the graph in pixels. The width of the HTML graph will default to 100 px in width.
- `p_background`: Six character hexadecimal color of chart background (not bar color).
- `p_bar_background`: Six character hexadecimal background color of chart bar (bar color).
- `p_format`: If this parameter is supplied, `p_size`, `p_background` and `p_bar_background` are ignored. + This parameter uses the following format: `PCT_GRAPH:<BACKGROUND>:<FOREGROUND>:<CHART_WIDTH>` + position 1: PCT_GRAPH format…
- `p_aria_labelledby`: Space separated list of one or more ID values referencing the elements that label the percent graph.
- `p_aria_label`: Value that labels the percent graph.

### `increment_calendar (procedure), deprecated`

```plsql
procedure increment_calendar;
```

Use this procedure to navigate to the next set of days in the calendar. Depending on what the calendar view is, this procedure navigates to the next month, week or day. If it is a Custom Calendar, the total number of days between the start date and end date…

**Deprecated:** 24.2

### `ir_clear (procedure), deprecated`

```plsql
procedure ir_clear (
    p_page_id      in number,
    p_report_alias in varchar2 default null );
```

This procedure clears any report filters including default filters. Only use this procedure in a page submit process.

**Parameters**

- `p_page_id`: Page of the current Oracle APEX application that contains an interactive report.
- `p_report_alias`: Identifies the saved report alias within the current application page. To clear a Primary report, `p_report_alias` must be `PRIMARY` or left as `NULL`. To clear a saved report, `p_report_alias` must be the name of the…

**Deprecated:** 4.2. Use `APEX_IR.CLEAR_REPORT` instead.

### `ir_delete_report (procedure), deprecated`

```plsql
procedure ir_delete_report(
    p_report_id           in number );
```

This procedure deletes a saved interactive report. It deletes all saved reports except the Primary Default report.

**Parameters**

- `p_report_id`: Report ID to delete within the current Oracle APEX application.

**Deprecated:** 4.2. Use `APEX_IR.DELETE_REPORT` instead.

### `ir_delete_subscription (procedure), deprecated`

```plsql
procedure ir_delete_subscription(
    p_subscription_id           in number );
```

This procedure deletes Interactive Report subscriptions.

**Parameters**

- `p_subscription_id`: Subscription ID to delete within the current workspace.

**Deprecated:** 4.2. Use `APEX_IR.DELETE_SUBSCRIPTION` instead.

### `ir_filter (procedure), deprecated`

```plsql
procedure ir_filter (
    p_page_id       in number,
    p_report_column in varchar2,
    p_operator_abbr in varchar2 default null,
    p_filter_value  in varchar2,
    p_report_alias in varchar2 default null );
```

This procedure creates a filter on an interactive report. Only use this procedure in a page submit process.

**Parameters**

- `p_page_id`: Page of the current Oracle APEX application that contains an interactive report.
- `p_report_column`: Name of the report SQL column (or column alias) to be filtered.
- `p_operator_abbr`: Filter type. Valid values are: + `EQ` = Equals + `NEQ` = Not Equals + `LT` = Less than + `LTE` = Less than or equal to + `GT` = Greater than + `GTE` = Greater than or equal to + `LIKE` = SQL Like operator + `N` = Null…
- `p_filter_value`: Value of filter, not used for `N` and `NN`.
- `p_report_alias`: Identifies the saved report alias within the current application page. To create a filter on a Primary report, `p_report_alias` must be `PRIMARY` or leave as `NULL`. To create a filter on a saved report,…

**Deprecated:** 4.2. Use `APEX_IR.ADD_FILTER` instead.

### `ir_reset (procedure), deprecated`

```plsql
procedure ir_reset (
    p_page_id      in number,
    p_report_alias in varchar2 default null );
```

This procedure resets report settings back to the default report settings. Resetting a report removes any customizations you have made.

**Parameters**

- `p_page_id`: Page of the current Oracle APEX application that contains an interactive report.
- `p_report_alias`: Identifies the saved report alias within the current application page. To reset a a Primary report, `p_report_alias` must be `PRIMARY` or left as `NULL`. To reset a saved report, `p_report_alias` must be the name of…

**Deprecated:** 4.2. Use `APEX_IR.RESET_REPORT` instead.

### `is_high_contrast_session (function)`

```plsql
function is_high_contrast_session
    return boolean;
```

This function returns a boolean TRUE if the session is in high contrast mode and returns a boolean FALSE if not in high contrast mode.

### `is_high_contrast_session_yn (function)`

```plsql
function is_high_contrast_session_yn
    return varchar2;
```

This function returns Y if the session is in high contrast mode and N if not in high contrast mode.

### `is_login_password_valid (function)`

```plsql
function is_login_password_valid (
   p_username in varchar2 default null,
   p_password in varchar2 default null )
   return boolean;
```

This function returns a Boolean result based on the validity of the password for a named user account in the current workspace. This function returns `TRUE` if the password matches and it returns `FALSE` if the password does not match.

**Parameters**

- `p_username`: User name in account.
- `p_password`: Password to be compared with password stored in the account.

**Returns:** true: The user credentials are valid. false: The user credentials are invalid. null: Credentials checking was delayed because of too many wrong combinations.

### `is_screen_reader_session (function)`

```plsql
function is_screen_reader_session
    return boolean;
```

The function `IS_SCREEN_READER_SESSION` returns a boolean `TRUE` if the session is in screen reader mode, and returns a boolean `FALSE` otherwise.

### `is_screen_reader_session_yn (function)`

```plsql
function is_screen_reader_session_yn
    return varchar2;
```

The function `IS_SCREEN_READER_SESSION_YN` returns a 'Y' if the session is in screen reader mode, and returns 'N' otherwise.

### `is_username_unique (function)`

```plsql
function is_username_unique (
   p_username              in varchar2)
   return boolean;
```

This function returns a Boolean result based on whether the named user account is unique in the workspace.

**Parameters**

- `p_username`: Identifies the user name to be tested.
