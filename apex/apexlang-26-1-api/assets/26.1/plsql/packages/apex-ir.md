# APEX_IR

Source: `core/wwv_flow_ir_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_IR_API`.

The `APEX_IR` package provides utilities you can use when programming in the Oracle APEX environment related to interactive reports. You can use the `APEX_IR` package to get an interactive report runtime query based on…

Full package contracts: [APEX_IR](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_IR.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_page_id       in number,
    p_region_id     in number,
    p_report_column in varchar2,
    p_filter_value  in varchar2,
    p_operator_abbr in varchar2 default null,
    p_report_id     in number default null
    );
```

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains an Interactive Report.
- `p_region_id`: The Interactive Report region (ID).
- `p_report_column`: The name of the report SQL column, or column alias, to be filtered.
- `p_filter_value`: The filter value. This value is not used for `N` and `NN`. Enter multiple values in a comma-separated list. Enclose multiple filter values separated by commas in backslash characters (\). For example, if the…
- `p_operator_abbr`: Filter type. Valid values are as follows: - `EQ` = Equals - `NEQ` = Not Equals - `LT` = Less than - `LTE` = Less than or equal to - `GT` = Greater Than - `GTE` = Greater than or equal to - `LIKE` = SQL Like operator -…
- `p_report_id`: The saved report ID within the current application page. If `p_report_id` is `NULL`, it adds the filter to the last viewed report.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_page_id       in number,
    p_region_id     in number,
    p_report_column in varchar2,
    p_filter_value  in varchar2,
    p_operator_abbr in varchar2 default null,
    p_report_alias  in varchar2 default null
    );
```

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains an Interactive Report.
- `p_region_id`: The Interactive Report region (ID).
- `p_report_column`: The name of the report SQL column, or column alias, to be filtered.
- `p_filter_value`: The filter value. This value is not used for `N` and `NN`. Enter multiple valuables in a comma-separated list. Enclose multiple filter values separated by commas in backslash characters (\). For example, if the…
- `p_operator_abbr`: Filter type. Valid values are as follows: - `EQ` = Equals - `NEQ` = Not Equals - `LT` = Less than - `LTE` = Less than or equal to - `GT` = Greater Than - `GTE` = Greater than or equal to - `LIKE` = SQL Like operator -…
- `p_report_alias`: The saved report alias within the current application page. If `p_report_alias` is `NULL`, it adds the filter to the last viewed report.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_page_id          in number,
    p_region_static_id in varchar2,
    p_report_column    in varchar2,
    p_filter_value     in varchar2,
    p_operator_abbr    in varchar2 default null,
    p_report_static_id in varchar2 default null );
```

This procedure creates a filter on an Interactive Report using the report Static ID. Note: The use of this procedure in a page rendering process causes report download issues (CSV, HTML, Email, and so on). When a user downloads the report, the Interactive Report…

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains an Interactive Report.
- `p_region_static_id`: The Interactive Report region Static ID.
- `p_report_column`: The name of the report SQL column, or column alias, to be filtered.
- `p_filter_value`: The filter value. This value is not used for `N` and `NN`. Enter multiple values in a comma-separated list. Enclose multiple filter values separated by commas in backslash characters (\). For example, if the…
- `p_operator_abbr`: Filter type. Valid values are as follows: - `EQ` = Equals - `NEQ` = Not Equals - `LT` = Less than - `LTE` = Less than or equal to - `GT` = Greater than - `GTE` = Greater than or equal to - `LIKE` = SQL Like operator -…
- `p_report_static_id`: The saved report alias within the current application page. If `p_report_static_id` is `NULL`, it adds the filter to the last viewed report.

### `change_report_owner (procedure)`

```plsql
procedure change_report_owner (
    p_report_id    in number,
    p_old_owner    in varchar2,
    p_new_owner    in varchar2);
```

This procedure changes the owner of a saved interactive report using a report ID. This procedure cannot change the owner of default interactive reports.

**Parameters**

- `p_report_id`: The saved report ID within the current application page.
- `p_old_owner`: The previous owner name to change from (case sensitive). The owner needs to be a valid login user accessing the report.
- `p_new_owner`: The new owner name to change to (case sensitive). The owner must be a valid login user accessing the report.

### `change_subscription_email (procedure)`

```plsql
procedure change_subscription_email (
    p_subscription_id    in number,
    p_email_address      in varchar2);
```

This procedure changes the interactive report subscription's email address. When an email is sent out, the subscription sends a message to the defined email address.

**Parameters**

- `p_subscription_id`: The ID of the subscription for which to change the email address within the current workspace.
- `p_email_address`: The new email address to change to. The email address needs to have a valid email syntax and cannot be set to `NULL`.

### `change_subscription_lang (procedure)`

```plsql
procedure change_subscription_lang (
    p_subscription_id    in number,
    p_language           in varchar2);
```

This procedure changes the interactive report subscription language, i.e. when an email is sent out, the subscription sends the message in the defined language.

**Parameters**

- `p_subscription_id`: The ID of the subscription within the current workspace.
- `p_language`: This is an IANA language code. Some examples include: `en`, `de`, `de-at`, `zh-cn`, and `pt-br`.

### `clear_report (procedure)`

```plsql
procedure clear_report (
    p_page_id      in number,
    p_region_id    in number,
    p_report_id    in number default null);
```

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains an Interactive Report.
- `p_region_id`: The Interactive Report region (ID).
- `p_report_id`: The saved report ID within the current application page. If `p_report_id` is `NULL`, it clears the settings of the last viewed report.

### `clear_report (procedure)`

```plsql
procedure clear_report (
    p_page_id      in number,
    p_region_id    in number,
    p_report_alias in varchar2 default null);
```

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains an Interactive Report.
- `p_region_id`: The Interactive Report region (ID).
- `p_report_alias`: The saved report alias within the current application page. If `p_report_alias` is `NULL`, it clears the settings of the last viewed report.

### `clear_report (procedure)`

```plsql
procedure clear_report (
    p_page_id          in number,
    p_region_static_id in varchar2,
    p_report_static_id in varchar2 default null );
```

! Procedure clears Interactive report settings using report_static_id as follows: ! control break, aggregate, flashback, chart, number of rows to display, ! filter, highlight, computation, group by ! Procedure does NOT clear the following: ! display column… Note: The use of this procedure in a page rendering process…

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains an Interactive Report.
- `p_region_static_id`: The Interactive Report region Static ID.
- `p_report_static_id`: The saved report Static ID within the current application page. If `p_report_static_id` is `NULL`, it clears the settings of the last viewed report.

### `clone_report (function)`

```plsql
function clone_report (
    p_report_id       in number,
    p_new_name        in varchar2,
    p_new_description in varchar2 default null,
    p_new_owner       in varchar2 default wwv_flow.g_user,
    p_new_is_public   in boolean  default false,
    p_replace_report  in boolean  default true )
    return number;
```

This function clones a user saved report and returns a new report ID. Note: You can clone into a Private or Public report, but you *cannot* clone into a default report.

**Parameters**

- `p_report_id`: The source report ID to clone.
- `p_new_name`: The new report name.
- `p_new_description`: The new report description.
- `p_new_owner`: The case-sensitive new owner of the report. If not passed, the current user is the owner.
- `p_new_is_public`: If new report is Public. If not passed, clones as Private report.
- `p_replace_report`: If `TRUE` ( the default), the report will be replaced if it exists. If `FALSE`, an error is raised if a report with the same name and owner already exists.

### `delete_report (procedure)`

```plsql
procedure delete_report (
    p_report_id          in number);
```

This procedure deletes saved interactive reports. The deleted saved report is removed from the current logged-in workspace and application. Note: The procedure deletes all saved reports except the Primary Default.

**Parameters**

- `p_report_id`: The ID of the report to delete within the current Oracle APEX application.

### `delete_subscription (procedure)`

```plsql
procedure delete_subscription (
    p_subscription_id    in number);
```

This procedure deletes interactive report subscriptions.

**Parameters**

- `p_subscription_id`: The ID of the subscription to delete within the current workspace.

### `export_saved_reports (function)`

```plsql
function export_saved_reports (
    p_report_ids           in wwv_flow_t_number,
    p_credential_static_id in varchar2 )
    return clob;
```

This function exports multiple saved reports from the current app and workspace. Note: This function supports exporting default or user saved reports. If calling outside of APEX, use `APEX_UTIL.SET_WORKSPACE` to set the current workspace.

**Parameters**

- `p_report_ids`: The array of report IDs to export.
- `p_credential_static_id`: The "Key Pair" authentication credential static ID. Create compatible public and private keys using OpenSSH, and use those to create a "Key Pair" workspace web credential. This credential is used to create a signature…

**Returns:** The signed and base64-encoded report export JSON object in CLOB.

### `get_last_viewed_report_id (function)`

```plsql
function get_last_viewed_report_id (
    p_page_id   in number,
    p_region_id in varchar2 )
    return number;
```

This function returns the last viewed base report ID of the specified page and region Static ID.

**Parameters**

- `p_page_id`: Page of the current Oracle APEX application that contains an interactive report.
- `p_region_id`: The interactive report Static ID or region ID.

### `get_report (function), deprecated`

```plsql
function get_report (
    p_page_id        in number,
    p_region_id      in number,
    p_report_id      in number default null,
    p_view           in varchar2 default c_view_report )
    return t_report;
```

Use `APEX_REGION.OPEN_QUERY_CONTEXT` instead. This function returns an interactive report runtime query.It works within the same application where the Interactive report exists and cannot be called…

**Parameters**

- `p_page_id`: Page of the current Oracle APEX application that contains an interactive report.
- `p_region_id`: The interactive report region ID.
- `p_report_id`: The saved report ID within the current application page. If `p_report_id` is NULL, the last viewed report query is retrieved.
- `p_view`: The view type available for the report. The values can be: - `APEX_IR.C_VIEW_REPORT`, - `APEX_IR.C_VIEW_GROUPBY` or - `APEX_IR.C_VIEW_PIVOT`. If `p_view` is NULL, the view currently used by the report is retrieved. If…

### `import_saved_reports (procedure)`

```plsql
procedure import_saved_reports (
    p_export_content       in clob,
    p_credential_static_id in varchar2,
    p_replace_report       in boolean  default true,
    p_new_owner            in varchar2 default wwv_flow.g_user,
    p_new_application_id   in number   default null );
```

This procedure imports saved report(s) into an app in the current workspace. Note: The procedure supports importing default or user saved reports. If calling outside of APEX, use `APEX_UTIL.SET_WORKSPACE` to set the current workspace.

**Parameters**

- `p_export_content`: The signed and base64-encoded report export JSON.
- `p_credential_static_id`: The "Key Pair" authentication credential static ID. The same credential used to sign the export content is used to verify it.
- `p_replace_report`: If `TRUE` ( the default), the report is replaced if it exists.
- `p_new_owner`: The case-sensitive new owner of the report(s). Only non-default reports can be overwritten with the `p_new_owner`.
- `p_new_application_id`: The new application ID of the report(s). The report(s) will be imported to the application containing valid interactive report region(s).

### `reset_report (procedure)`

```plsql
procedure reset_report (
    p_page_id      in number,
    p_region_id    in number,
    p_report_id    in number default null);
```

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains an Interactive Report.
- `p_region_id`: The Interactive Report region (ID).
- `p_report_id`: The saved report ID within the current application page. If `p_report_id` is `NULL`, it resets the settings of the last viewed report.

### `reset_report (procedure)`

```plsql
procedure reset_report (
    p_page_id      in number,
    p_region_id    in number,
    p_report_alias in varchar2 default null);
```

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains an Interactive Report.
- `p_region_id`: The Interactive Report region (ID).
- `p_report_alias`: The saved report alias within the current application page. If `p_report_alias` is `NULL`, it resets the settings of the last viewed report.

### `reset_report (procedure)`

```plsql
procedure reset_report (
    p_page_id          in number,
    p_region_static_id in varchar2,
    p_report_static_id in varchar2 default null );
```

This procedure resets report settings to the developer-defined default settings using the report Static ID. Note: The use of this procedure in a page rendering process causes report download issues (CSV, HTML, Email, and so on). When a user downloads the report, the Interactive Report…

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains an Interactive Report.
- `p_region_static_id`: The Interactive Report region Static ID.
- `p_report_static_id`: The saved report Static ID within the current application page. If `p_report_static_id` is `NULL`, it resets the settings of the last viewed report.

### `validate_report_id (function)`

```plsql
function validate_report_id (
    p_page_id       in number,
    p_region_id     in number,
    p_report_id     in number )
    return number;
```

Function validates whether the report_id belongs to the region ID
