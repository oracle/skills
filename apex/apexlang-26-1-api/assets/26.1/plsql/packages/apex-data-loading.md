# APEX_DATA_LOADING

Source: `core/wwv_flow_data_loading_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_DATA_LOADING_API`.

The `APEX_DATA_LOADING` package provides the ability to load data by calling an application data loading definition. This can be used in place of native data loading.

Full package contracts: [APEX_DATA_LOADING](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_DATA_LOADING.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `get_file_profile (function)`

```plsql
function get_file_profile (
    p_application_id   in number      default wwv_flow.g_flow_id,
    p_static_id        in varchar2 )
    return clob;
```

This function returns the file profile ( determined by the data loading definition ) in JSON format.

**Parameters**

- `p_application_id`: ID of the application which contains the the data load definition.
- `p_static_id`: Static ID of the data loading definition to execute.

**Returns:** Returns file profile computed from the data load definition in JSON format.

### `load_data (function)`

```plsql
function load_data (
    p_application_id   in number      default wwv_flow.g_flow_id,
    p_static_id        in varchar2,
    p_data_to_load     in blob,
    p_xlsx_sheet_name  in varchar2    default null )
    return t_data_load_result;
```

**Parameters**

- `p_application_id`: ID of the application which contains the data load definition.
- `p_static_id`: Static ID of the data loading definition to execute.
- `p_data_to_load`: BLOB file to be loaded.
- `p_xlsx_sheet_name`: For XLSX files, the worksheet to extract.

**Returns:** Loading status information, containing processed rows and error rows.

### `load_data (function)`

```plsql
function load_data (
    p_application_id   in number      default wwv_flow.g_flow_id,
    p_static_id        in varchar2,
    p_data_to_load     in clob,
    p_xlsx_sheet_name  in varchar2    default null )
    return t_data_load_result;
```

**Parameters**

- `p_application_id`: ID of the application which contains the data load definition.
- `p_static_id`: Static ID of the data loading definition to execute.
- `p_data_to_load`: CLOB file to be loaded.
- `p_xlsx_sheet_name`: For XLSX files, the worksheet to extract.

**Returns:** Loading status information, containing processed rows and error rows.
