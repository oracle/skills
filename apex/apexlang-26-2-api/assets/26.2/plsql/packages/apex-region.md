# APEX_REGION

Source: `core/wwv_flow_region_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_REGION_API`.

The `APEX_REGION` package is the public API for handling regions.

Full package contracts: [APEX_REGION](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_REGION.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `clear (procedure)`

```plsql
procedure clear (
    p_application_id  in number  default wwv_flow.g_flow_id,
    p_page_id         in number,
    p_region_id       in number,
    p_component_id    in number  default null );
```

**Parameters**

- `p_application_id`: ID of the application which the region is on.
- `p_page_id`: ID of the page which the region is on.
- `p_region_id`: ID of a specific region.
- `p_component_id`: Region component ID to use. For Interactive Reports this is the saved report ID within the current application page.

### `clear (procedure)`

```plsql
procedure clear (
    p_application_id in number default wwv_flow.g_flow_id,
    p_page_id        in number,
    p_static_id      in varchar2,
    p_component_id   in number default null );
```

**Parameters**

- `p_application_id`: ID of the application which the region is on.
- `p_page_id`: ID of the page which the region is on.
- `p_static_id`: Static ID of a specific region.
- `p_component_id`: Region component ID to use. For Interactive Reports this is the saved report ID within the current application page.

### `export_data (function)`

```plsql
function export_data(
    p_format                    in wwv_flow_data_export_api.t_format,
    p_page_id                   in number,
    p_region_id                 in number,
    p_component_id              in number                                   default null,
    p_view_mode                 in varchar2                                 default null,
    p_additional_filters        in wwv_flow_exec_api.t_filters              default wwv_flow_exec_api.c_empty_filters,
    p_max_rows                  in number                                   default null,
    p_parent_column_values      in wwv_flow_exec_api.t_parameters           default wwv_flow_exec_api.c_empty_parameters,
    p_as_clob                   in boolean                                  default false,
    p_file_name                 in varchar2                                 default null,
    p_page_size                 in wwv_flow_data_export_api.t_size          default wwv_flow_data_export_api.c_size_letter,
    p_orientation               in wwv_flow_data_export_api.t_orientation   default wwv_flow_data_export_api.c_orientation_portrait,
    p_strip_rich_text           in boolean                                  default false,
    p_data_only                 in boolean                                  default false,
    p_pdf_accessible            in boolean                                  default false,
    p_xml_include_declaration   in boolean                                  default true )
    return wwv_flow_data_export_api.t_export;
```

This function exports current region data. Note: Only native regions are supported at this time.

**Parameters**

- `p_format`: Export format. Valid values are: `XLSX`, `PDF`, `HTML`, `CSV`, `XML`, `PXML`, `JSON` and `PJSON`.
- `p_page_id`: ID of the page which the region is on.
- `p_region_id`: ID of a specific region to open the query context for.
- `p_component_id`: Region component ID to use. For Interactive Reports and Interactive Grids this is the saved report ID within the current application page, for JET charts use the chart series ID.
- `p_view_mode`: The view type available for the report. The values can be: `APEX_IR.C_VIEW_REPORT`, `APEX_IR.C_VIEW_GROUPBY`, `APEX_IR.C_VIEW_PIVOT`, `APEX_IG.C_VIEW_GRID`, `APEX_IG.C_VIEW_ICON`, `APEX_IG.C_VIEW_DETAIL` or…
- `p_additional_filters`: Additional filters to apply to the context.
- `p_max_rows`: Maximum amount of rows to get. Default unlimited.
- `p_parent_column_values`: For the detail grid in an Interactive Grid Master-Detail relationship. Use this parameter to pass in values for the master-detail parent column(s).
- `p_as_clob`: Returns the export contents as a `CLOB`. Does not work with binary export formats like `PDF` and `XLSX`. Defaults to `FALSE`.
- `p_file_name`: Defines the filename of the export.
- `p_page_size`: Report page size. Available options include: Letter, Legal, Tabloid, A4, A3, Custom.
- `p_orientation`: Report page orientation. Available options include: Vertical, Horizontal
- `p_strip_rich_text`: Whether to remove markup from column values for `CSV` and `XLSX`. Only for Interactive Reports and Interactive Grids.
- `p_data_only`: Whether to include column groups, control breaks, aggregates and highlights.
- `p_pdf_accessible`: Whether to include accessibility tags in the `PDF`. Defaults to `FALSE`.
- `p_xml_include_declaration`: Whether to include the `XML` declaration. Defaults to `TRUE`.

**Returns:** The export file contents and mime_type and, optionally, the report layout.

### `get_cache_date (function)`

```plsql
function get_cache_date (
   p_application_id in number,
   p_page_id        in number,
   p_static_id      in varchar2 )
   return date;
```

This function returns the date and time a specified region was cached either for the user issuing the call, or for all users if the page was not set to be cached by user.

**Parameters**

- `p_application_id`: The identification number (ID) of the application.
- `p_page_id`: The page number (ID).
- `p_static_id`: The region Static ID.

### `get_id (function)`

```plsql
function get_id(
    p_application_id in number default wwv_flow.g_flow_id,
    p_page_id        in number,
    p_dom_static_id  in varchar2 )
    return number;
```

**Parameters**

- `p_application_id`: ID of the application which contains the region. Defaults to the current application.
- `p_page_id`: ID of the page which contains the region.
- `p_dom_static_id`: HTML DOM ID of the desired region.

### `get_id (function)`

```plsql
function get_id(
    p_application_id in number default wwv_flow.g_flow_id,
    p_page_id        in number,
    p_name           in varchar2 )
    return number;
```

**Parameters**

- `p_application_id`: ID of the application which contains the region. Defaults to the current application.
- `p_page_id`: ID of the page which contains the region.
- `p_name`: Name of the desired region.

### `is_read_only (function)`

```plsql
function is_read_only return boolean;
```

Copyright (c) 2012, 2025, Oracle and/or its affiliates. Filename: wwv_flow_region_api.sql The `APEX_REGION` package is the public API for handling regions. Modified: pawolf 04/12/2012 - Created This function returns `TRUE` if the current region is rendered…

### `open_query_context (function)`

```plsql
function open_query_context(
    p_page_id               in number,
    p_region_id             in number,
    p_component_id          in number                         default null,
    p_view_mode             in varchar2                       default null,
    p_additional_filters    in wwv_flow_exec_api.t_filters    default wwv_flow_exec_api.c_empty_filters,
    p_outer_sql             in varchar2                       default null,
    p_first_row             in number                         default null,
    p_max_rows              in number                         default null,
    p_total_row_count       in boolean                        default false,
    p_total_row_count_limit in number                         default null,
    p_parent_column_values  in wwv_flow_exec_api.t_parameters default wwv_flow_exec_api.c_empty_parameters )
    return wwv_flow_exec_api.t_context;
```

**Parameters**

- `p_page_id`: ID of the page where the region is on.
- `p_region_id`: ID of a specific region to open the query context for.
- `p_component_id`: Region component ID to use. For Interactive Reports and Interactive Grids this is the saved report ID within the current application page. For JET charts use the chart series ID.
- `p_view_mode`: The view type available for the report. The values can be: `APEX_IR.C_VIEW_REPORT`, `APEX_IR.C_VIEW_GROUPBY`, `APEX_IR.C_VIEW_PIVOT`, `APEX_IG.C_VIEW_GRID`, `APEX_IG.C_VIEW_ICON`, `APEX_IG.C_VIEW_DETAIL` or…
- `p_additional_filters`: Additional filters to apply to the context.
- `p_outer_sql`: Outer SQL query to wrap around the region SQL query. Use the `#APEX$SOURCE_DATA#` to reference the region source (`apex_exec.c_data_source_table_name` constant). If this parameter is specified, then the `p_columns`…
- `p_first_row`: Row index to start fetching at. Defaults to 1.
- `p_max_rows`: Maximum amount of rows to get. Default unlimited.
- `p_total_row_count`: Whether to retrieve the total row count. Defaults to `FALSE`. If used together with the `p_outer_sql` parameter, make sure to add the `APEX$TOTAL_ROW_COUNT` column to the select list of the `p_outer_sql` query.
- `p_total_row_count_limit`: Upper limit of rows to process the query on. This applies to Interactive Report aggregations or ordering. Default is no limit.
- `p_parent_column_values`: For the detail grid in an Interactive Grid Master-Detail relationship. Use this parameter to pass in values for the master-detail parent column(s).

### `open_query_context (function)`

```plsql
function open_query_context (
    p_page_id               in number,
    p_static_id             in varchar2,
    p_component_id          in number                         default null,
    p_view_mode             in varchar2                       default null,
    p_additional_filters    in wwv_flow_exec_api.t_filters    default wwv_flow_exec_api.c_empty_filters,
    p_outer_sql             in varchar2                       default null,
    p_first_row             in number                         default null,
    p_max_rows              in number                         default null,
    p_total_row_count       in boolean                        default false,
    p_total_row_count_limit in number                         default null,
    p_parent_column_values  in wwv_flow_exec_api.t_parameters default wwv_flow_exec_api.c_empty_parameters )
    return wwv_flow_exec_api.t_context;
```

**Parameters**

- `p_page_id`: ID of the page where the region is on.
- `p_static_id`: static id of a specific region to open the query context for.
- `p_component_id`: Region component ID to use. For Interactive Reports and Interactive Grids this is the saved report ID within the current application page. For JET charts use the chart series ID.
- `p_view_mode`: The view type available for the report. The values can be: `APEX_IR.C_VIEW_REPORT`, `APEX_IR.C_VIEW_GROUPBY`, `APEX_IR.C_VIEW_PIVOT`, `APEX_IG.C_VIEW_GRID`, `APEX_IG.C_VIEW_ICON`, `APEX_IG.C_VIEW_DETAIL` or…
- `p_additional_filters`: Additional filters to apply to the context.
- `p_outer_sql`: Outer SQL query to wrap around the region SQL query. Use the `#APEX$SOURCE_DATA#` to reference the region source (`apex_exec.c_data_source_table_name` constant). If this parameter is specified, then the `p_columns`…
- `p_first_row`: Row index to start fetching at. Defaults to 1.
- `p_max_rows`: Maximum amount of rows to get. Default unlimited.
- `p_total_row_count`: Whether to retrieve the total row count. Defaults to `FALSE`. If used together with the `p_outer_sql` parameter, make sure to add the `APEX$TOTAL_ROW_COUNT` column to the select list of the `p_outer_sql` query.
- `p_total_row_count_limit`: Upper limit of rows to process the query on. This applies to Interactive Report aggregations or ordering. Default is no limit.
- `p_parent_column_values`: For the detail grid in an Interactive Grid Master-Detail relationship. Use this parameter to pass in values for the master-detail parent column(s).

### `purge_cache (procedure)`

```plsql
procedure purge_cache (
    p_application_id       in number default wwv_flow.g_flow_id,
    p_page_id              in number default null,
    p_region_id            in number default null,
    p_current_session_only in boolean default false );
```

**Parameters**

- `p_application_id`: ID of the application where the region caches should be purged. Defaults to the current application.
- `p_page_id`: ID of the page where the region caches should be purged. If no value is specified (which is the default) all regions of the application will be purged.
- `p_region_id`: ID of a specific region on a page. If no value is specified all regions of the specified page will be purged.
- `p_current_session_only`: Specify `TRUE` if you only want to purge entries that were saved for the current session. Defaults to `FALSE`.

### `purge_cache (procedure)`

```plsql
procedure purge_cache (
    p_application_id       in number   default wwv_flow.g_flow_id,
    p_page_id              in number   default null,
    p_static_id            in varchar2 default null,
    p_current_session_only in boolean  default false );
```

**Parameters**

- `p_application_id`: ID of the application where the region caches should be purged. Defaults to the current application.
- `p_page_id`: ID of the page where the region caches should be purged. If no value is specified (which is the default) all regions of the application will be purged.
- `p_static_id`: Static ID of a specific region on a page. if no value is specified all regions of the specified page will be purged.
- `p_current_session_only`: Specify `TRUE` if you only want to purge entries that where saved for the current session. Defaults to `FALSE`.

### `reset (procedure)`

```plsql
procedure reset (
    p_application_id  in number  default wwv_flow.g_flow_id,
    p_page_id         in number,
    p_region_id       in number,
    p_component_id    in number  default null );
```

**Parameters**

- `p_application_id`: ID of the application which the region is on.
- `p_page_id`: ID of the page which the region is on.
- `p_region_id`: ID of a specific region.
- `p_component_id`: Region component ID to use. For Interactive Reports and Interactive Grids this is the saved report ID within the current application page.

### `reset (procedure)`

```plsql
procedure reset (
    p_application_id   in number  default wwv_flow.g_flow_id,
    p_page_id          in number,
    p_static_id        in varchar2,
    p_component_id     in number  default null );
```

**Parameters**

- `p_application_id`: ID of the application which the region is on.
- `p_page_id`: ID of the page which the region is on.
- `p_static_id`: Static ID of a specific region.
- `p_component_id`: Region component ID to use. For Interactive Reports and Interactive Grids this is the saved report ID within the current application page.
