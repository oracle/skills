# APEX_DATA_EXPORT

Source: `core/wwv_flow_data_export_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_DATA_EXPORT_API`.

Full package contracts: [APEX_DATA_EXPORT](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_DATA_EXPORT.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_aggregate (procedure)`

```plsql
procedure add_aggregate(
    p_aggregates            in out nocopy t_aggregates,
    p_label                 in            t_label,
    p_format_mask           in            varchar2                        default null,
    p_display_column        in            wwv_flow_exec_api.t_column_name,
    p_value_column          in            wwv_flow_exec_api.t_column_name,
    p_overall_label         in            t_label                         default null,
    p_overall_value_column  in            wwv_flow_exec_api.t_column_name default null );
```

This procedure adds an aggregate to the aggregate collection. Aggregate collections can be passed to the `EXPORT` calls in order to add an aggregate row. This procedure can be used in combination with control breaks or standalone for overall aggregates. If…

**Parameters**

- `p_aggregates`: Aggregate collection.
- `p_label`: Aggregate label.
- `p_format_mask`: Format mask to apply on the aggregate value.
- `p_display_column`: Name of the column where to display the aggregate
- `p_value_column`: Name of the column which contains the value of the aggregate.
- `p_overall_label`: Overall label.
- `p_overall_value_column`: Name of the column which contains the value of the overall aggregate.

### `add_column (procedure)`

```plsql
procedure add_column (
    p_columns               in out nocopy t_columns,
    p_name                  in            wwv_flow_exec_api.t_column_name,
    p_heading               in            varchar2                        default null,
    p_format_mask           in            varchar2                        default null,
    p_heading_alignment     in            t_alignment                     default null,
    p_value_alignment       in            t_alignment                     default null,
    p_width                 in            number                          default null,
    p_is_column_break       in            boolean                         default false,
    p_is_frozen             in            boolean                         default false,
    p_column_group_idx      in            pls_integer                     default null );
```

This procedure adds a column to the column collection. Column collections can be passed to the `EXPORT` calls in order to return only a subset of the columns in the export. If an empty column collection (or no column collection) passes, all columns defined…

**Parameters**

- `p_columns`: Column collection.
- `p_name`: Column name.
- `p_heading`: Column heading text.
- `p_format_mask`: Format mask to apply. Useful for XLSX exports where native data types are used.
- `p_heading_alignment`: Column heading alignment. Valid values are: `LEFT`, `CENTER`, `RIGHT`. See also C_ALIGN_* constants.
- `p_value_alignment`: Column value alignment. Valid values are: `LEFT`, `CENTER`, `RIGHT`. See also C_ALIGN_* constants.
- `p_width`: PDF only. The column width. By default the units are as percentage. The units can be modified by updating the width_units of the print config.
- `p_is_column_break`: Whether to use this column for control breaks.
- `p_is_frozen`: XLSX only. Whether the column is frozen.
- `p_column_group_idx`: The index of a column group. If used, this column will part of the column group.

### `add_column_group (procedure)`

```plsql
procedure add_column_group (
    p_column_groups     in out nocopy t_column_groups,
    p_idx               out           pls_integer,
    p_name              in            varchar2,
    p_alignment         in            t_alignment     default c_align_center,
    p_parent_group_idx  in            pls_integer     default null );
```

This procedure adds a column group to the column group collection. Column group collections can be passed to the `EXPORT` calls in order to group columns using an extra header row. If an empty column group collection (or no column group collection) passes,…

**Parameters**

- `p_column_groups`: Column group collection.
- `p_idx`: The generated index in the columns collection.
- `p_name`: Column group name.
- `p_alignment`: Column group alignment. See C_ALIGN_* constants.
- `p_parent_group_idx`: The index of a parent column group.

### `add_highlight (procedure)`

```plsql
procedure add_highlight (
    p_highlights        in out nocopy t_highlights,
    p_id                in            pls_integer,
    p_value_column      in            wwv_flow_exec_api.t_column_name,
    p_display_column    in            wwv_flow_exec_api.t_column_name default null,
    p_text_color        in            t_color                         default null,
    p_background_color  in            t_color                         default null );
```

This procedure adds a highlight to the highlight collection. Highlight collections can be passed to the `EXPORT` calls in order to highlight a row or a column in a row. If no highlight collection (or an empty highlight collection) is passed, no highlights…

**Parameters**

- `p_highlights`: Highlight collection.
- `p_id`: ID of the highlight.
- `p_value_column`: Name of the column where to check for the highlight ID.
- `p_display_column`: Name of the column where to display the highlight. Leave empty for row highlights.
- `p_text_color`: Hex color code of the text (`#FF0000`).
- `p_background_color`: Hex color code of the background. (`#FF0000`).

### `download (procedure)`

```plsql
procedure download (
    p_export              in out nocopy t_export,
    p_content_disposition in t_content_disposition default c_attachment,
    p_add_file_extension  in boolean               default true,
    p_stop_apex_engine    in boolean               default true );
```

This procedure downloads the data export. Note: This procedure internally calls `APEX_APPLICATION.STOP_APEX_ENGINE`, if `p_stop_apex_engine` is set to `TRUE` (default). This will stop any further processing after downloading…

**Parameters**

- `p_export`: The result object of an export.
- `p_content_disposition`: Specifies whether to download the print document or display inline. Use constants `C_ATTACHMENT` and `C_INLINE`.
- `p_add_file_extension`: Whether APEX should add the file extension to the filename based on the export format.
- `p_stop_apex_engine`: Whether to call `APEX_APPLICATION.STOP_APEX_ENGINE`.

### `export (function)`

```plsql
function export (
    p_context                 in wwv_flow_exec_api.t_context,
    p_format                  in t_format,
    p_as_clob                 in boolean                      default false,
    p_columns                 in t_columns                    default c_empty_columns,
    p_column_groups           in t_column_groups              default c_empty_column_groups,
    p_aggregates              in t_aggregates                 default c_empty_aggregates,
    p_highlights              in t_highlights                 default c_empty_highlights,
    p_file_name               in varchar2                     default null,
    p_print_config            in t_print_config               default c_empty_print_config,
    p_page_header             in varchar2                     default null,
    p_page_footer             in varchar2                     default null,
    p_supplemental_text       in varchar2                     default null,
    p_csv_enclosed_by         in varchar2                     default null,
    p_csv_separator           in varchar2                     default null,
    p_pdf_accessible          in boolean                      default false,
    p_xml_include_declaration in boolean                      default true )
    return t_export;
```

This function exports the query context in the specified format.

**Parameters**

- `p_context`: Context object from the EXEC infrastructure.
- `p_format`: Export format. See `C_FORMAT_*` constants.
- `p_as_clob`: Exports as a CLOB instead of BLOB (default `FALSE`).
- `p_columns`: Collection of column attributes beginning with column breaks, then in the order of display.
- `p_column_groups`: Collection of column group attributes in the order of levels and display.
- `p_aggregates`: Collection of aggregates.
- `p_highlights`: Collection of highlights.
- `p_file_name`: Defines the file name of the export.
- `p_print_config`: Used for EXCEL and PDF to set the print attributes.
- `p_page_header`: Text to appear in the header section of the document. Overrides the page header from `p_print_config`.
- `p_page_footer`: Text to appear in the footer section of the document. Overrides the page footer from `p_print_config`.
- `p_supplemental_text`: Text at the top of all download formats.
- `p_csv_enclosed_by`: Used for CSV to enclose the output.
- `p_csv_separator`: Used for CSV to separate the column values.
- `p_pdf_accessible`: Used for PDF to create an accessible PDF.
- `p_xml_include_declaration`: Used for XML to generate the XML declaration as the first line.

**Returns:** The export file as object which includes the contents, MIME type, and file name.

### `get_print_config (function)`

```plsql
function get_print_config(
    p_units                   in t_unit         default c_unit_inches,
    p_paper_size              in t_size         default c_size_letter,
    p_width_units             in t_width_unit   default c_width_unit_percentage,
    p_width                   in number         default 11,
    p_height                  in number         default 8.5,
    p_orientation             in t_orientation  default c_orientation_landscape,
    p_page_header             in varchar2       default null,
    p_page_header_font_color  in t_color        default '#000000',
    p_page_header_font_family in t_font_family  default c_font_family_helvetica,
    p_page_header_font_weight in t_font_weight  default c_font_weight_normal,
    p_page_header_font_size   in number         default 12,
    p_page_header_alignment   in t_alignment    default c_align_center,
    p_page_footer             in varchar2       default null,
    p_page_footer_font_color  in t_color        default '#000000',
    p_page_footer_font_family in t_font_family  default c_font_family_helvetica,
    p_page_footer_font_weight in t_font_weight  default c_font_weight_normal,
    p_page_footer_font_size   in number         default 12,
    p_page_footer_alignment   in t_alignment    default c_align_center,
    p_header_bg_color         in t_color        default '#EEEEEE',
    p_header_font_color       in t_color        default '#000000',
    p_header_font_family      in t_font_family  default c_font_family_helvetica,
    p_header_font_weight      in t_font_weight  default c_font_weight_bold,
    p_header_font_size        in number         default 10,
    p_body_bg_color           in t_color        default '#FFFFFF',
    p_body_font_color         in t_color        default '#000000',
    p_body_font_family        in t_font_family  default c_font_family_helvetica,
    p_body_font_weight        in t_font_weight  default c_font_weight_normal,
    p_body_font_size          in number         default 10,
    p_border_width            in number         default .5,
    p_border_color            in t_color        default '#666666' ) return t_print_config;
```

This function prepares the print config to style the data export. - The colors are specified using hexadecimal (hex) notation, RGB color codes, or HTML color names. - The alignment options include: left, center, right - The font family options include:…

**Parameters**

- `p_units`: Select the units used to specify page width and height. See `C_UNIT_*` constants.
- `p_paper_size`: PDF only. Select the report page size. To type in your own page width and height, select Custom. See `C_SIZE_*` constants.
- `p_width_units`: PDF only. Select the units used to specify column widths. See `C_WIDTH_UNIT_*` constants.
- `p_width`: PDF only. The width of the page.
- `p_height`: PDF only. The height of the page.
- `p_orientation`: The orientation for the page. PDF only. See `C_ORIENTATION_*` constants.
- `p_page_header`: Text to appear in the header section of the document.
- `p_page_header_font_color`: The page header font color.
- `p_page_header_font_family`: The page header font family. See `C_FONT_FAMILY_*` constants.
- `p_page_header_font_weight`: The page header font weight. See `C_FONT_WEIGHT_*` constants.
- `p_page_header_font_size`: The page header font size.
- `p_page_header_alignment`: The page header text alignment. See `C_ALIGN_*` constants.
- `p_page_footer_font_size`: The page footer font size.
- `p_page_footer`: Text to appear in the footer section of the document.
- `p_page_footer_font_color`: The page footer font color.
- `p_page_footer_font_family`: The page footer font family. See `C_FONT_FAMILY_*` constants.
- `p_page_footer_font_weight`: The page footer font weight. See `C_FONT_WEIGHT_*` constants.
- `p_page_footer_font_size`: The page footer font size.
- `p_page_footer_alignment`: The page footer text alignment. See `C_ALIGN_*` constants.
- `p_header_bg_color`: The table header background color.
- `p_header_font_color`: The table header font color.
- `p_header_font_family`: The table header font family. See `C_FONT_FAMILY_*` constants.
- `p_header_font_weight`: The table header font weight. See `C_FONT_WEIGHT_*` constants.
- `p_header_font_size`: The table header font size.
- `p_body_bg_color`: The table body background color.
- `p_body_font_color`: The table body font color.
- `p_body_font_family`: The table body font family. See `C_FONT_FAMILY_*` constants.
- `p_body_font_weight`: The table body font weight. See `C_FONT_WEIGHT_*` constants.
- `p_body_font_size`: The table body font size.
- `p_border_width`: The width of the borders.
- `p_border_color`: The color of the borders.

**Returns:** The print config to style the data export.
