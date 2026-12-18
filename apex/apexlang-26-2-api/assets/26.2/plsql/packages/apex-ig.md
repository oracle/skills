# APEX_IG

Source: `core/wwv_flow_interactive_grid_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_INTERACTIVE_GRID_API`.

Full package contracts: [APEX_IG](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_IG.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_page_id               in number,
    p_region_id             in number,
    p_filter_value          in varchar2,
    p_column_name           in varchar2 default null,
    p_operator_abbr         in varchar2 default null,
    p_is_case_sensitive     boolean     default false,
    p_report_id             in number   default null,
    p_multi_value_separator in varchar2 default null );
```

**Parameters**

- `p_page_id`: Page of the current Oracle APEX application that contains the interactive grid.
- `p_region_id`: The interactive grid region (ID).
- `p_filter_value`: The filter value. This value is not used for operator `N` and `NN`.
- `p_column_name`: The name of the report SQL column, or column alias, to define the filter on. When not set, a row filter is defined
- `p_operator_abbr`: The filter type to use for the column filter. Valid values are: - `EQ` = Equals - `NEQ` = Not Equals - `GT` = Greater Than - `GTE` = Greater than or equal to - `LT` = Less than - `LTE` = Less than or equal to - `N` =…
- `p_report_id`: The saved report ID within the current application page. If `p_report_id` is `NULL`, it adds the filter to the last viewed report settings.
- `p_multi_value_separator`: Separator for multi-value filters ( IN/NIN operators ).

### `add_filter (procedure), deprecated`

```plsql
procedure add_filter (
    p_page_id               in number,
    p_region_id             in number,
    p_filter_value          in varchar2,
    p_column_name           in varchar2 default null,
    p_operator_abbr         in varchar2 default null,
    p_is_case_sensitive     boolean     default false,
    p_report_name           in varchar2 default null,
    p_multi_value_separator in varchar2 default null );
```

Use `APEX_IG.ADD_FILTER@report_static_id` instead. Note: Oracle recommends only using this procedure in a page submit process, as the use of this procedure in a page rendering process causes report download issues (CSV, HTML, Email,…

**Parameters**

- `p_page_id`: Page of the current Oracle APEX application that contains the interactive grid.
- `p_region_id`: The interactive grid region (ID).
- `p_filter_value`: The filter value. This value is not used for operator `N` and `NN`.
- `p_column_name`: The name of the report SQL column, or column alias, to define the filter on. When not set, a row filter is defined
- `p_operator_abbr`: The filter type to use for the column filter. Valid values are: - `EQ` = Equals - `NEQ` = Not Equals - `GT` = Greater Than - `GTE` = Greater than or equal to - `LT` = Less than - `LTE` = Less than or equal to - `N` =…
- `p_report_name`: The saved report name within the current application page. If `p_report_name` is `NULL`, it adds the filter to the last viewed report settings.
- `p_multi_value_separator`: Separator for multi-value filters ( IN/NIN operators ).

### `add_filter (procedure)`

```plsql
procedure add_filter (
    p_page_id               in number,
    p_region_static_id      in varchar2,
    p_filter_value          in varchar2,
    p_column_name           in varchar2 default null,
    p_operator_abbr         in varchar2 default null,
    p_is_case_sensitive     in boolean  default false,
    p_report_static_id      in varchar2 default null,
    p_multi_value_separator in varchar2 default null );
```

This procedure creates a filter on an interactive grid using a report Static ID. Note: Oracle recommends only using this procedure in a page submit process, as the use of this procedure in a page rendering process causes report download issues (CSV, HTML, Email,…

**Parameters**

- `p_page_id`: Page of the current Oracle APEX application that contains the interactive grid.
- `p_region_static_id`: The interactive grid region Static ID.
- `p_filter_value`: The filter value. This value is not used for operator `N` and `NN`.
- `p_column_name`: The name of the report SQL column, or column alias, to define the filter on. When not set, a row filter is defined
- `p_operator_abbr`: The filter type to use for the column filter. Valid values are: - `EQ` = Equals - `NEQ` = Not Equals - `GT` = Greater Than - `GTE` = Greater than or equal to - `LT` = Less than - `LTE` = Less than or equal to - `N` =…
- `p_is_case_sensitive`: Case sensitivity of the row search filter. This value is not used for a column filter, where `p_report_column` is set. Valid values are as follows: - `TRUE` - `FALSE` (This is the default value.)
- `p_report_static_id`: The saved report Static ID within the current application page.
- `p_multi_value_separator`: Separator for multi-value filters ( IN/NIN operators ).

### `change_report_owner (procedure)`

```plsql
procedure change_report_owner (
    p_application_id  in number default wwv_flow.g_flow_id,
    p_report_id       in number,
    p_old_owner       in varchar2,
    p_new_owner       in varchar2 );
```

This procedure changes the owner of a non-primary saved report (public, private, alternative) for the current application, using a report ID. This procedure cannot change the owner of the default interactive grid report.

**Parameters**

- `p_application_id`: The application ID containing the interactive grid. If `p_application_id` is `NULL`, it defaults to the application ID in `apex_application.g_flow_id`.
- `p_report_id`: The saved report ID the current Oracle APEX application.
- `p_old_owner`: The previous owner name of the report, to change from (case sensitive). The owner must be a valid login user accessing the report.
- `p_new_owner`: The new owner name to change the report ownership to (case sensitive). The owner must be a valid login user accessing the report.

### `clear_report (procedure)`

```plsql
procedure clear_report (
    p_page_id      in number,
    p_region_id    in number,
    p_report_id    in number default null );
```

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains the interactive grid.
- `p_region_id`: The interactive grid region ID.
- `p_report_id`: The saved report ID within the current application page. If `p_report_id` is `NULL`, it clears the last viewed report settings.

### `clear_report (procedure)`

```plsql
procedure clear_report (
    p_page_id      in number,
    p_region_id    in number,
    p_report_name  in varchar2 default null );
```

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains the interactive grid.
- `p_region_id`: The interactive grid region ID.
- `p_report_name`: The saved report name within the current application page. If `p_report_name` is `NULL`, it clears the last viewed report settings.

### `clear_report (procedure)`

```plsql
procedure clear_report (
    p_page_id          in number,
    p_region_static_id in varchar2,
    p_report_static_id in varchar2 default null );
```

This procedure clears report filter settings to the developer defined default settings using the report static ID. Note: Oracle recommends only using this procedure in a page submit process, as the use of this procedure in a page rendering process causes report download issues (CSV, HTML, Email,…

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains the interactive grid.
- `p_region_static_id`: The interactive grid region Static ID.
- `p_report_static_id`: The saved report Static ID within the current application page. If `p_report_static_id` is `NULL`, it clears the last viewed report settings.

### `delete_report (procedure)`

```plsql
procedure delete_report (
    p_application_id  in number default wwv_flow.g_flow_id,
    p_report_id       in number );
```

This procedure deletes a saved interactive grid report (public, private, alternative) except the Primary Default. It deletes a specific saved report in the current logged in workspace and application.

**Parameters**

- `p_application_id`: The application ID containing the interactive grid. If `p_application_id` is `NULL`, it defaults to the application ID in `apex_application.g_flow_id`.
- `p_report_id`: The saved report ID to delete within the current Oracle APEX application.

### `get_last_viewed_report_id (function)`

```plsql
function get_last_viewed_report_id (
    p_page_id   in number,
    p_region_id in varchar2 )
    return number;
```

This function returns the last viewed base report ID of the specified page and region Static ID.

**Parameters**

- `p_page_id`: The page of the current application that contains the Interactive Grid.
- `p_region_id`: The Interactive Grid region Static ID or region ID.

**Returns:** The Interactive Grid report ID for the last viewed report.

### `reset_report (procedure)`

```plsql
procedure reset_report (
   p_page_id      in number,
   p_region_id    in number,
   p_report_id    in number default null );
```

**Parameters**

- `p_page_id`: The page of the current Oracle APEX application that contains the interactive grid.
- `p_region_id`: The interactive grid region ID.
- `p_report_id`: The saved interactive grid report ID within the current application page. If `p_report_id` is `NULL`, it resets the last viewed report settings.

### `reset_report (procedure)`

```plsql
procedure reset_report (
    p_page_id      in number,
    p_region_id    in number,
    p_report_name in varchar2 default null );
```

**Parameters**

- `p_page_id`: Page of the current Oracle APEX application that contains the interactive grid.
- `p_region_id`: The interactive grid region ID.
- `p_report_name`: The saved interactive grid report ID within the current application page. If `p_report_name` is `NULL`, it resets the last viewed report's settings.

### `reset_report (procedure)`

```plsql
procedure reset_report (
    p_page_id          in number,
    p_region_static_id in varchar2,
    p_report_static_id in varchar2 default null );
```

This procedure resets report settings to the developer defined default settings using the report Static ID.

**Parameters**

- `p_page_id`: Page of the current Oracle APEX application that contains the interactive grid.
- `p_region_static_id`: The interactive grid region Static ID.
- `p_report_static_id`: The saved interactive grid report Static ID within the current application page. If `p_report_static_id` is `NULL`, it resets the last viewed report's settings.

### `validate_report_id (function)`

```plsql
function validate_report_id (
    p_ig_id         in number,
    p_page_id       in number,
    p_report_id     in number )
    return number;
```

Function validates whether the report_id belongs to the region ID

**Parameters**

- `p_ig_id`: The interactive grid ID
- `p_page_id`: Page of the current Oracle APEX application that contains the interactive grid
- `p_report_id`: The saved interactive grid report ID within the current application page

**Returns:** The Interactive Grid report ID within the current application page
