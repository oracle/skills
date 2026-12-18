# APEX_DATA_PARSER

Source: `core/wwv_flow_data_parser.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_DATA_PARSER`.

This package contains the implementation for the file parser in APEX. `APEX_DATA_PARSER` supports XML, JSON, CSV and XLSX files. The most important function in this package is the `PARSE` function, which is implemented…

Full package contracts: [APEX_DATA_PARSER](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_DATA_PARSER.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `assert_file_type (function)`

```plsql
function assert_file_type(
    p_file_name in varchar2,
    p_file_type in t_file_type ) return boolean;
```

This function checks whether the extension of the file name matches the specified file type.

**Parameters**

- `p_file_name`: The name of the file to assert.
- `p_file_type`: File type to assert.

**Returns:** `TRUE`, if the file name matches the specified extension, `FALSE` otherwise.

### `discover (function)`

```plsql
function discover(
    p_content                   in blob,
    p_file_name                 in varchar2,
    p_decimal_char              in varchar2     default null,
    p_xlsx_sheet_name           in varchar2     default null,
    p_row_selector              in varchar2     default null,
    p_csv_row_delimiter         in varchar2     default LF,
    p_csv_col_delimiter         in varchar2     default null,
    p_csv_enclosed              in varchar2     default '"',
    p_skip_rows                 in pls_integer  default null,
    p_nullif                    in varchar2     default null,
    p_force_trim_whitespace     in varchar2     default 'Y',
    p_file_charset              in varchar2     default 'AL32UTF8',
    p_max_rows                  in number       default 200,
    p_xml_namespaces            in varchar2     default null,
    p_hierarchy_levels          in number       default null
) return clob;
```

This is a function to discover the column profile of a file. This function calls `parse()`and then returns the generated file profile. This function is a shortcut which can be used instead of first calling `parse()` and then `get_file_profile()`.

**Parameters**

- `p_content`: The file content to be parsed, as a BLOB.
- `p_file_name`: The name of the file used to derive the file type.
- `p_decimal_char`: Use this decimal character when trying to detect `NUMBER` data types. If not specified, the procedure will auto-detect the decimal character.
- `p_xlsx_sheet_name`: For XLSX workbooks. The name of the worksheet to parse. If omitted, the function uses the first worksheet found. See `GET_XLSX_WORKSHEETS`.
- `p_row_selector`: Row Selector to use for XML or JSON files. Pointer to the array/list of rows within the JSON or XML file. If omitted, the function will: - For **XML** files: Use /*/* (first tag under the root tag) as the row selector.…
- `p_csv_row_delimiter`: Row delimiter for CSV files; defaults to Linefeed (LF). Overrides the default row delimiter for CSV parsing.
- `p_csv_col_delimiter`: Column delimiter for parsing CSV files. If not provided, `APEX_DATA_PARSER` will choose ",", ";", "#", "|" or [Tab], based on occurrence in the first line.
- `p_csv_enclosed`: Character which optionally encloses values for the CSV parser. Overrides the default row delimiter for CSV parsing.
- `p_skip_rows`: The amount of rows to skip before parsing. For XML and JSON parsing to get the same behavior as for CSV and XLSX parsing.
- `p_nullif`: Similar to SQL `NULLIF` function: If the column has this value, return `NULL`.
- `p_force_trim_whitespace`: Whether to force trim enquoted whitespace from parsed values.
- `p_file_charset`: File encoding; defaults to Unicode (UTF-8).
- `p_max_rows`: The parser stops after processing this amount of rows.
- `p_xml_namespaces`: XML namespaces to use when parsing XML files.
- `p_hierarchy_levels`: For internal use only.

**Returns:** CLOB containing the file profile in JSON format.

### `get_columns (function)`

```plsql
function get_columns(
    p_profile in clob )
    return wwv_flow_t_parser_columns pipelined;
```

This function returns the columns of a parser profile as a table in order to be consumed by Oracle APEX components.

**Parameters**

- `p_profile`: File profile to be used for parsing. The file profile might have been computed in a previous `PARSE()` or `DISCOVER()` invocation.

**Returns:** Profile column information as rows of `APEX_T_PARSER_COLUMNS`.

### `get_file_profile (function)`

```plsql
function get_file_profile
    return clob;
```

This function returns the current file profile (determined by the last `PARSE` or `DISCOVER` invocation) in JSON format. The file profile contains meta data about the parsed files such as the CSV delimiter, the XLSX worksheet name and the columns found…

**Returns:** Returns the file profile of the last `PARSE` invocation in JSON format.

### `get_file_type (function)`

```plsql
function get_file_type(
    p_file_name in varchar2 )
    return t_file_type;
```

This function returns a file type, based on a file name extension.

**Parameters**

- `p_file_name`: File name to get the file type.

**Returns:** Returns the file type as `t_file_type`.

### `get_xlsx_worksheets (function)`

```plsql
function get_xlsx_worksheets(
    p_content in blob )
    return wwv_flow_t_parser_worksheets;
```

This function returns information about worksheets within an XLSX workbook (.xlsx file), as a list of `apex_t_parser_worksheet` instances. When the name of an XLSX worksheet is to be passed to the functions `PARSE` or `DISCOVER`, use the value of the…

**Parameters**

- `p_content`: XLSX workbook as a BLOB.

**Returns:** Table with worksheet information.

### `json_to_profile (function)`

```plsql
function json_to_profile(
    p_json in clob )
    return t_file_profile;
```

This function converts a file profile in JSON format to an instance of the `t_file_profile` record type.

**Parameters**

- `p_json`: The data profile in JSON format.

**Returns:** Returns the file profile as an instance of the t_file_profile record type.

### `parse (function)`

```plsql
function parse(
    p_content                      in blob,
    p_file_name                    in varchar2     default null,
    p_file_type                    in t_file_type  default null,
    p_file_profile                 in clob         default null,
    p_detect_data_types            in varchar2     default 'Y',
    p_decimal_char                 in varchar2     default null,
    p_xlsx_sheet_name              in varchar2     default null,
    p_row_selector                 in varchar2     default null,
    p_csv_row_delimiter            in varchar2     default LF,
    p_csv_col_delimiter            in varchar2     default null,
    p_csv_enclosed                 in varchar2     default '"',
    p_skip_rows                    in pls_integer  default null,
    p_add_headers_row              in varchar2     default 'N',
    p_nullif                       in varchar2     default null,
    p_force_trim_whitespace        in varchar2     default 'N',
    p_file_charset                 in varchar2     default 'AL32UTF8',
    p_max_rows                     in number       default null,
    p_return_rows                  in number       default null,
    p_store_profile_to_collection  in varchar2     default null,
    p_xml_namespaces               in varchar2     default null,
    p_fix_excel_precision          in varchar2     default 'N',
    p_hierarchy_levels             in number       default null
) return wwv_flow_t_parser_table pipelined;
```

Parses XML, XLSX, CSV or JSON files and returns rows of the `apex_t_parser_row` type. The computed file profile can be retrieved using `GET_FILE_PROFILE` after parsing is completed. Either `p_file_name`, `p_file_type` or `p_file_profile` parameter must be… Note: The `p_detect_data_types` parameter defaults to `TRUE`.…

**Parameters**

- `p_content`: The file content to be parsed, as a BLOB.
- `p_file_name`: The name of the file; only used to derive the file type. Either `p_file_name`, `p_file_type` or `p_file_profile` parameter must be passed in.
- `p_file_type`: The type of the file to be parsed. Use this to explicitly pass the file type in. Either `p_file_name`, `p_file_type` or `p_file_profile` parameter must be passed in.
- `p_file_profile`: The file profile (obtained from a previous `PARSE` or `DISCOVER` call) to be used for file parsing. Either `p_file_name`, `p_file_type` or `p_file_profile` parameter must be passed in. If passed in again, the function…
- `p_detect_data_types`: Whether to detect data types (NUMBER, DATE, TIMESTAMP) during parsing. If set to `Y`(the default), the function will compute the file profile and also add data type information to it. If set to `N`, all columns will be…
- `p_decimal_char`: Use this decimal character when trying to detect NUMBER data types. If not specified,the procedure will auto-detect the decimal character.
- `p_xlsx_sheet_name`: For XLSX workbooks. The name of the worksheet to parse. If omitted, the function uses the first worksheet found. See `GET_XLSX_WORKSHEETS`.
- `p_row_selector`: Row Selector to use for XML or JSON files. Pointer to the array/list of rows within the JSON or XML file. If omitted, the function will: - For **XML** files: Use /*/* (first tag under the root tag) as the row selector.…
- `p_csv_row_delimiter`: Row delimiter for CSV files; defaults to Linefeed (LF). Overrides the default row delimiter for CSV parsing.
- `p_csv_col_delimiter`: Column delimiter for parsing CSV files. If not provided, `APEX_DATA_PARSER` will choose ",", ";", "#", "|" or [Tab], based on occurrence in the first line.
- `p_csv_enclosed`: Character which optionally encloses values for the CSV parser. Overrides the default row delimiter for CSV parsing.
- `p_skip_rows`: Skip the first N rows when parsing.
- `p_add_headers_row`: Whether to prepend parser results with the column headers; this is useful for XML and JSON parsing to get the same behavior as for CSV and XLSX parsing.
- `p_nullif`: Similar to SQL `NULLIF` function: If the column has this value, return `NULL`.
- `p_force_trim_whitespace`: Whether to force trim enquoted whitespace from parsed values.
- `p_file_charset`: File encoding; defaults to Unicode (UTF-8).
- `p_max_rows`: The parser stops after processing this amount of rows.
- `p_return_rows`: The parser stops returning rows after this amount of rows. However, parsing and data type detection continues until the end of the file or until `P_MAX_ROWS` rows have been processed, or until the rownum < x clause of…
- `p_store_profile_to_collection`: Store the computed file profile as the CLOB001 member into this collection after parsing is completed. Useful to persist the file profile for the lifetime of the current APEX session.
- `p_xml_namespaces`: XML namespaces to use when parsing XML files.
- `p_fix_excel_precision`: Whether to round numbers in XLSX files to 15 significant digits. This is useful for XLSX files generated by Microsoft Excel. Excel stores numeric values as floating point numbers with a maximum of 15 significant…
- `p_hierarchy_levels`: For internal use only.

**Returns:** Rows of the `apex_t_parser_row` type.

### `profile_to_json (function)`

```plsql
function profile_to_json(
    p_file_profile in t_file_profile )
    return clob;
```

This function converts a structured file profile to JSON format.

**Parameters**

- `p_file_profile`: The data profile as an instance of `t_file_profile`.

**Returns:** The file profile in JSON format.

### `set_parser_flags (procedure)`

```plsql
procedure set_parser_flags(
    p_name     in varchar2,
    p_value    in varchar2 );
```

This procedure set flags to control parser behavior. Existing flags include: `CSV_BACKSLASH_ESCAPING`: If 'Y', the parser treats the backslash character as additional escape for the enclosed character. Defaults to 'Y' for backwards compatibility. ! *…

**Parameters**

- `p_name`: Name of the flag to set.
- `p_value`: Value to set.
